import 'dart:typed_data';

import 'package:absorb/services/book_upload.dart';
import 'package:flutter_test/flutter_test.dart';

class _Server implements UploadTransport {
  final int size;
  int received = 0;
  int cancels = 0;
  final sent = <int>[];

  /// Failures to throw from chunk calls, in order; null lets one through.
  final List<UploadException?> fail;

  /// The server keeps the bytes of a chunk whose answer got lost.
  final bool keepsLostChunk;
  String completeStatus = 'completed';
  String? completeError;

  /// Failures to throw from get and complete calls, in order.
  final getFail = <UploadException?>[];
  UploadException? completeFail;
  String status = 'receiving';

  _Server(this.size, {List<UploadException?>? fail, this.keepsLostChunk = false}) : fail = [...?fail];

  UploadSession _s([String? as, String? error]) => UploadSession(
      id: 's', sizeBytes: size, receivedBytes: received, chunkSizeBytes: 4, status: as ?? status, errorCode: error, bookId: 7);

  @override
  Future<UploadSession> create(
          {required String fileName, required int size, required String key, required int libraryId, int? folderId}) async =>
      _s();

  @override
  Future<UploadSession> chunk(String id, int offset, Uint8List bytes) async {
    expect(offset, received);
    final error = fail.isEmpty ? null : fail.removeAt(0);
    if (error != null) {
      if (keepsLostChunk) received += bytes.length;
      throw error;
    }
    sent.add(bytes.length);
    received += bytes.length;
    return _s();
  }

  @override
  Future<UploadSession> get(String id) async {
    final error = getFail.isEmpty ? null : getFail.removeAt(0);
    if (error != null) throw error;
    return _s();
  }

  @override
  Future<UploadSession> complete(String id) async {
    final error = completeFail;
    if (error != null) throw error;
    return _s(completeStatus, completeError);
  }

  @override
  Future<void> cancel(String id) async => cancels++;
}

class _FiledOnComplete extends _Server {
  _FiledOnComplete(super.size);

  @override
  Future<UploadSession> complete(String id) async {
    status = 'completed';
    throw _lost;
  }
}

Future<int?> _send(_Server server, {Future<Uint8List> Function(int, int)? read, bool Function()? cancelled}) =>
    uploadBookFile(server,
        fileName: 'a.epub',
        size: server.size,
        key: 'k',
        libraryId: 1,
        read: read ?? (a, b) async => Uint8List(b - a),
        cancelled: cancelled,
        retryDelay: Duration.zero,
        pollDelay: Duration.zero);

const _lost = UploadException(UploadProblem.network, retryable: true);

Matcher _problem(UploadProblem p) => throwsA(isA<UploadException>().having((e) => e.problem, 'problem', p));

void main() {
  test('sends in chunks and returns the book', () async {
    final server = _Server(10);
    expect(await _send(server), 7);
    expect(server.sent, [4, 4, 2]);
  });

  test('carries on after a lost chunk without sending it twice', () async {
    final server = _Server(10, fail: [_lost], keepsLostChunk: true);
    expect(await _send(server), 7);
    expect(server.sent, [4, 2]);
  });

  test('gives up after repeated losses and keeps the session to resume', () async {
    final server = _Server(10, fail: List.filled(10, _lost));
    await expectLater(_send(server), _problem(UploadProblem.network));
    expect(server.cancels, 0);
  });

  test('a failed resync is retried too', () async {
    final server = _Server(10, fail: [_lost])..getFail.addAll([_lost, _lost]);
    expect(await _send(server), 7);
    expect(server.sent, [4, 4, 2]);
  });

  test('a lost answer to complete is checked with the server', () async {
    final server = _Server(10)
      ..completeFail = _lost
      ..status = 'completed';
    server.received = 10;
    // Filed already when taken up again: complete is not asked.
    expect(await _send(server), 7);

    final lost = _FiledOnComplete(10);
    expect(await _send(lost), 7);
    expect(lost.cancels, 0);
  });

  test('a failed poll does not fail the upload', () async {
    final server = _Server(10)
      ..completeStatus = 'processing'
      ..getFail.add(_lost);
    expect(await _send(server), 7);
  });

  test('a refusal is not retried', () async {
    final server = _Server(10, fail: [const UploadException(UploadProblem.storageFull)]);
    await expectLater(_send(server), _problem(UploadProblem.storageFull));
    expect(server.sent, isEmpty);
    expect(server.cancels, 1);
  });

  test('a file cut short does not loop', () async {
    final server = _Server(10);
    await expectLater(_send(server, read: (a, b) async => Uint8List(0)), _problem(UploadProblem.unreadable));
  });

  test('cancelling frees the session', () async {
    final server = _Server(10);
    await expectLater(_send(server, cancelled: () => server.received > 0), throwsA(isA<UploadCancelled>()));
    expect(server.cancels, 1);
  });

  test('a failed import says why', () async {
    final server = _Server(4)
      ..completeStatus = 'failed'
      ..completeError = 'UPLOAD_CONTENT_INVALID';
    await expectLater(_send(server), _problem(UploadProblem.content));
    expect(server.cancels, 0);
  });

  test('checks a file before sending it', () {
    const lib = UploadLibrary(id: 1, name: 'L', allowedFormats: ['epub', 'exe']);
    expect(uploadFormatsFor(lib), ['epub']);
    expect(checkUploadFile('A.EPUB', 10, lib, 100), isNull);
    expect(checkUploadFile('a.pdf', 10, lib, 100), UploadProblem.format);
    expect(checkUploadFile('epub', 10, lib, 100), UploadProblem.format);
    expect(checkUploadFile('a.epub', 0, lib, 100), UploadProblem.empty);
    expect(checkUploadFile('a.epub', 101, lib, 100), UploadProblem.tooLarge);
    expect(checkUploadFile('a.epub', 101, lib, null), isNull);
  });

  test('a broken session answer is an error, not a crash', () {
    expect(() => UploadSession.fromJson('<html>'), throwsA(isA<UploadException>()));
    expect(() => UploadSession.fromJson(<String, dynamic>{}), throwsA(isA<UploadException>()));
  });
}
