import 'dart:math' as math;
import 'dart:typed_data';

/// Adding a book file to a BookOrbit library through its upload sessions, the
/// same chunked route its web app uses.

class UploadLibrary {
  final int id;
  final String name;

  /// Lower case extensions; empty means the server takes every format.
  final List<String> allowedFormats;
  final List<({int id, String name})> folders;

  const UploadLibrary({required this.id, required this.name, this.allowedFormats = const [], this.folders = const []});
}

/// What this account may upload, and where.
class UploadInfo {
  final List<UploadLibrary> libraries;

  /// Null when the server did not say.
  final int? maxBytes;

  const UploadInfo({required this.libraries, this.maxBytes});
}

const bookUploadFormats = [
  'epub', 'kepub', 'pdf', 'djvu', 'mobi', 'azw', 'azw3', 'cbz', 'cbr', 'cb7', 'fb2', //
  'm4b', 'm4a', 'mp3', 'opus', 'ogg', 'flac',
];

/// The formats a picked file may have for [library].
List<String> uploadFormatsFor(UploadLibrary library) {
  if (library.allowedFormats.isEmpty) return bookUploadFormats;
  return [for (final f in bookUploadFormats) if (library.allowedFormats.contains(f)) f];
}

enum UploadProblem {
  noPermission,
  readOnlyKey,
  tooLarge,
  empty,
  format,
  content,
  duplicate,
  storageFull,
  target,
  unreadable,
  network,
  server,
}

/// Why [fileName] of [size] bytes can't go to [library], before anything is sent.
UploadProblem? checkUploadFile(String fileName, int size, UploadLibrary library, int? maxBytes) {
  final dot = fileName.lastIndexOf('.');
  final ext = dot < 0 ? '' : fileName.substring(dot + 1).toLowerCase();
  if (!uploadFormatsFor(library).contains(ext)) return UploadProblem.format;
  if (size <= 0) return UploadProblem.empty;
  if (maxBytes != null && size > maxBytes) return UploadProblem.tooLarge;
  return null;
}

/// The problem behind a refusal, from its status and BookOrbit's errorCode.
UploadProblem uploadProblemOf(int status, String? code) => switch (code) {
      'UPLOAD_TOO_LARGE' => UploadProblem.tooLarge,
      'UPLOAD_EMPTY' => UploadProblem.empty,
      'UPLOAD_FORMAT_UNSUPPORTED' || 'UPLOAD_FORMAT_NOT_ALLOWED' => UploadProblem.format,
      'UPLOAD_CONTENT_INVALID' => UploadProblem.content,
      'UPLOAD_DUPLICATE' || 'UPLOAD_DESTINATION_CONFLICT' => UploadProblem.duplicate,
      'UPLOAD_STORAGE_FULL' => UploadProblem.storageFull,
      'UPLOAD_TARGET_INVALID' => UploadProblem.target,
      'API_KEY_READ_ONLY' => UploadProblem.readOnlyKey,
      _ => switch (status) {
          403 => UploadProblem.noPermission,
          413 => UploadProblem.tooLarge,
          507 => UploadProblem.storageFull,
          _ => UploadProblem.server,
        },
    };

class UploadException implements Exception {
  final UploadProblem problem;

  /// Worth sending the same bytes again.
  final bool retryable;
  const UploadException(this.problem, {this.retryable = false});

  @override
  String toString() => 'UploadException(${problem.name})';
}

/// Where a session stands, as the server answers.
class UploadSession {
  final String id;
  final int sizeBytes;
  final int receivedBytes;
  final int chunkSizeBytes;
  final String status;
  final String? errorCode;
  final int? bookId;

  const UploadSession({
    required this.id,
    required this.sizeBytes,
    required this.receivedBytes,
    required this.chunkSizeBytes,
    required this.status,
    this.errorCode,
    this.bookId,
  });

  static UploadSession fromJson(Object? json) {
    if (json is! Map || json['id'] is! String) throw const UploadException(UploadProblem.server);
    int n(String key) => (json[key] as num?)?.toInt() ?? 0;
    return UploadSession(
      id: json['id'] as String,
      sizeBytes: n('sizeBytes'),
      receivedBytes: n('receivedBytes'),
      chunkSizeBytes: n('chunkSizeBytes'),
      status: '${json['status'] ?? ''}',
      errorCode: json['errorCode'] as String?,
      bookId: (json['bookId'] as num?)?.toInt(),
    );
  }
}

/// The server calls an upload is made of. Each throws [UploadException].
abstract class UploadTransport {
  Future<UploadSession> create(
      {required String fileName, required int size, required String key, required int libraryId, int? folderId});
  Future<UploadSession> chunk(String id, int offset, Uint8List bytes);
  Future<UploadSession> get(String id);
  Future<UploadSession> complete(String id);
  Future<void> cancel(String id);
}

/// Sends a file and returns its new book id (null when the server is still
/// filing it). [read] gives the bytes from start up to end. A chunk lost on the
/// way is picked up from where the server says it is.
Future<int?> uploadBookFile(
  UploadTransport server, {
  required String fileName,
  required int size,
  required String key,
  required int libraryId,
  int? folderId,
  required Future<Uint8List> Function(int start, int end) read,
  void Function(double fraction)? onProgress,
  bool Function()? cancelled,
  Duration retryDelay = const Duration(seconds: 2),
  Duration pollDelay = const Duration(milliseconds: 1500),
  int maxRetries = 3,
  int maxPolls = 400,
}) async {
  var session = await server.create(
      fileName: fileName, size: size, key: key, libraryId: libraryId, folderId: folderId);
  final id = session.id;
  var completing = false;
  bool filed() => session.status == 'processing' || session.status == 'completed';
  try {
    var failures = 0;
    while (session.status == 'receiving' && session.receivedBytes < size) {
      if (cancelled?.call() == true) throw const UploadCancelled();
      final start = session.receivedBytes;
      final step = session.chunkSizeBytes > 0 ? session.chunkSizeBytes : 1024 * 1024;
      final Uint8List bytes;
      try {
        bytes = await read(start, math.min(start + step, size));
      } catch (_) {
        throw const UploadException(UploadProblem.unreadable);
      }
      // A file cut short under us would otherwise loop on empty chunks.
      if (bytes.isEmpty) throw const UploadException(UploadProblem.unreadable);
      try {
        session = await server.chunk(id, start, bytes);
        if (session.receivedBytes <= start) throw const UploadException(UploadProblem.server, retryable: true);
        failures = 0;
      } on UploadException catch (e) {
        // Asking where it stands can fail too while the network is down.
        var error = e;
        while (true) {
          if (!error.retryable || ++failures > maxRetries) throw error;
          await Future<void>.delayed(retryDelay * failures);
          if (cancelled?.call() == true) throw const UploadCancelled();
          try {
            session = await server.get(id);
            break;
          } on UploadException catch (again) {
            error = again;
          }
        }
      }
      onProgress?.call((session.receivedBytes / size).clamp(0.0, 1.0));
    }
    // A session taken up again may have been filed already.
    if (!filed()) {
      if (cancelled?.call() == true) throw const UploadCancelled();
      completing = true;
      try {
        session = await server.complete(id);
      } on UploadException catch (e) {
        if (!e.retryable) rethrow;
        // Only the answer may have been lost.
        await Future<void>.delayed(retryDelay);
        try {
          session = await server.get(id);
        } on UploadException {
          throw e;
        }
        if (!filed()) throw e;
      }
    }
    completing = true;
    failures = 0;
    for (var i = 0; session.status == 'processing' && session.bookId == null && i < maxPolls; i++) {
      await Future<void>.delayed(pollDelay);
      try {
        session = await server.get(id);
        failures = 0;
      } on UploadException catch (e) {
        if (!e.retryable || ++failures > maxRetries) rethrow;
        await Future<void>.delayed(retryDelay * failures);
      }
    }
    if (session.status != 'completed' && session.status != 'processing') {
      throw UploadException(uploadProblemOf(0, session.errorCode));
    }
    return session.bookId;
  } catch (e) {
    // Once the server has been asked to file it, it can't be taken back. After
    // a passing failure the session stays, to carry on with the same key.
    if (!completing && !(e is UploadException && e.retryable)) {
      try {
        await server.cancel(id);
      } catch (_) {}
    }
    rethrow;
  }
}

class UploadCancelled implements Exception {
  const UploadCancelled();
}
