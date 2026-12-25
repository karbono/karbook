import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/book_upload.dart';
import '../utils/file_size.dart';
import '../widgets/absorb_page_header.dart';
import '../widgets/book_detail_sheet.dart';

/// Sends one book file from the device into a BookOrbit library.
class BookUploadScreen extends StatefulWidget {
  final UploadInfo info;

  const BookUploadScreen({super.key, required this.info});

  static Future<void> open(BuildContext context, UploadInfo info) => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => BookUploadScreen(info: info)),
      );

  @override
  State<BookUploadScreen> createState() => _BookUploadScreenState();
}

class _BookUploadScreenState extends State<BookUploadScreen> {
  late UploadLibrary _library = _initialLibrary();
  late int _folderId = _library.folders.first.id;
  PlatformFile? _file;
  bool _uploading = false;
  bool _cancel = false;
  double _progress = 0;
  String? _error;
  int? _doneBookId;
  bool _done = false;

  /// Kept while the same file is retried, so the server carries on where it was.
  String _key = '';

  String _newKey() => 'absorb-${DateTime.now().microsecondsSinceEpoch}';

  /// Android and iOS hand over a copy of the picked file in the app's cache,
  /// which is ours to delete.
  void _dropCopy(PlatformFile? file, {String? unless}) {
    if (kIsWeb || !(Platform.isAndroid || Platform.isIOS)) return;
    final path = file?.path;
    if (path == null || path == unless) return;
    File(path).delete().then<void>((_) {}, onError: (Object e) => debugPrint('[Upload] copy not deleted: $e'));
  }

  UploadLibrary _initialLibrary() {
    final selected = context.read<LibraryProvider>().selectedLibraryId;
    return widget.info.libraries.firstWhere((l) => '${l.id}' == selected, orElse: () => widget.info.libraries.first);
  }

  @override
  void dispose() {
    _cancel = true;
    _dropCopy(_file);
    super.dispose();
  }

  String _problemText(AppLocalizations l, UploadProblem problem) => switch (problem) {
        UploadProblem.noPermission => l.libxUploadNoPermission,
        UploadProblem.readOnlyKey => l.libxUploadReadOnlyKey,
        UploadProblem.tooLarge => l.libxUploadTooLarge,
        UploadProblem.empty => l.libxUploadEmpty,
        UploadProblem.format => l.libxUploadFormat,
        UploadProblem.content => l.libxUploadContent,
        UploadProblem.duplicate => l.libxUploadDuplicate,
        UploadProblem.storageFull => l.libxUploadStorageFull,
        UploadProblem.target => l.libxUploadTarget,
        UploadProblem.unreadable => l.libxUploadUnreadable,
        UploadProblem.network => l.libxUploadNetwork,
        UploadProblem.server => l.libxUploadServer,
      };

  Future<void> _pick() async {
    final l = AppLocalizations.of(context)!;
    try {
      // Any type: Android hides book formats it has no MIME type for when
      // the picker is asked to filter. The extension is checked here.
      final result = await FilePicker.platform.pickFiles(type: FileType.any, withData: kIsWeb);
      final file = result?.files.singleOrNull;
      if (file == null) return;
      if (!mounted) return _dropCopy(file);
      _dropCopy(_file, unless: file.path);
      final problem = checkUploadFile(file.name, file.size, _library, widget.info.maxBytes);
      setState(() {
        _file = file;
        _key = _newKey();
        _done = false;
        _error = problem == null ? null : _problemText(l, problem);
      });
    } catch (e) {
      debugPrint('[Upload] picker: $e');
      if (mounted) setState(() => _error = l.libxUploadUnreadable);
    }
  }

  Future<void> _upload() async {
    final l = AppLocalizations.of(context)!;
    final file = _file;
    final api = context.read<AuthProvider>().apiService;
    final transport = api?.bookUploadTransport;
    if (file == null || transport == null) return;
    final problem = checkUploadFile(file.name, file.size, _library, widget.info.maxBytes);
    if (problem != null) {
      setState(() => _error = _problemText(l, problem));
      return;
    }
    setState(() {
      _uploading = true;
      _cancel = false;
      _progress = 0;
      _error = null;
    });
    RandomAccessFile? handle;
    try {
      final bytes = file.bytes;
      if (bytes == null) handle = await File(file.path!).open();
      final bookId = await uploadBookFile(
        transport,
        fileName: file.name,
        size: file.size,
        // A different place is a different upload to the server.
        key: '$_key.${_library.id}.$_folderId',
        libraryId: _library.id,
        folderId: _folderId,
        read: (start, end) async {
          if (bytes != null) return Uint8List.sublistView(bytes, start, end);
          await handle!.setPosition(start);
          return handle!.read(end - start);
        },
        onProgress: (p) {
          if (mounted) setState(() => _progress = p);
        },
        cancelled: () => _cancel,
      );
      _dropCopy(file);
      if (!mounted) return;
      setState(() {
        _done = true;
        _doneBookId = bookId;
        _file = null;
      });
      context.read<LibraryProvider>().refresh();
    } on UploadCancelled {
      // The user's own choice, and the screen already shows the file again.
      // Its session is gone, so sending it again is a new upload.
      _key = _newKey();
    } on UploadException catch (e) {
      if (!e.retryable) _key = _newKey();
      if (mounted) setState(() => _error = _problemText(l, e.problem));
    } catch (e) {
      debugPrint('[Upload] $e');
      _key = _newKey();
      if (mounted) setState(() => _error = l.libxUploadUnreadable);
    } finally {
      await handle?.close();
      if (mounted) setState(() => _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final file = _file;
    final ready = file != null && checkUploadFile(file.name, file.size, _library, widget.info.maxBytes) == null;

    InputDecoration field(String label) => InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        );

    return PopScope(
      canPop: !_uploading,
      child: Scaffold(
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
              child: Row(children: [
                Expanded(child: AbsorbPageHeader(title: l.libxUploadTitle, padding: EdgeInsets.zero)),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                  onPressed: _uploading ? null : () => Navigator.pop(context),
                ),
              ]),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView(padding: const EdgeInsets.all(16), children: [
                    DropdownButtonFormField<int>(
                      key: const ValueKey('library'),
                      initialValue: _library.id,
                      isExpanded: true,
                      decoration: field(l.libxUploadLibrary),
                      items: [
                        for (final lib in widget.info.libraries)
                          DropdownMenuItem(value: lib.id, child: Text(lib.name, overflow: TextOverflow.ellipsis)),
                      ],
                      onChanged: _uploading
                          ? null
                          : (id) => setState(() {
                                _library = widget.info.libraries.firstWhere((x) => x.id == id);
                                _folderId = _library.folders.first.id;
                                _error = null;
                              }),
                    ),
                    if (_library.folders.length > 1) ...[
                      const SizedBox(height: 12),
                      DropdownButtonFormField<int>(
                        key: ValueKey('folder-${_library.id}'),
                        initialValue: _folderId,
                        isExpanded: true,
                        decoration: field(l.libxUploadFolder),
                        items: [
                          for (final f in _library.folders)
                            DropdownMenuItem(value: f.id, child: Text(f.name, overflow: TextOverflow.ellipsis)),
                        ],
                        onChanged: _uploading ? null : (id) => setState(() => _folderId = id ?? _folderId),
                      ),
                    ],
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: _uploading ? null : _pick,
                      icon: const Icon(Icons.attach_file_rounded),
                      label: Text(l.libxUploadChoose),
                    ),
                    const SizedBox(height: 6),
                    Text(l.libxUploadFormats(uploadFormatsFor(_library).join(', ')),
                        style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    if (file != null) ...[
                      const SizedBox(height: 12),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.menu_book_rounded),
                        title: Text(file.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                        subtitle: Text(formatFileSize(file.size)),
                      ),
                    ],
                    if (_error != null) ...[
                      const SizedBox(height: 8),
                      Text(_error!, style: tt.bodyMedium?.copyWith(color: cs.error)),
                    ],
                    const SizedBox(height: 12),
                    if (_uploading) ...[
                      LinearProgressIndicator(value: _progress >= 1 ? null : _progress),
                      const SizedBox(height: 6),
                      Text(_progress >= 1 ? l.libxUploadProcessing : l.libxUploadProgress((_progress * 100).floor()),
                          textAlign: TextAlign.center),
                      if (_progress < 1)
                        TextButton(
                          onPressed: _cancel ? null : () => setState(() => _cancel = true),
                          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
                        ),
                    ] else
                      FilledButton.icon(
                        onPressed: ready ? _upload : null,
                        icon: const Icon(Icons.upload_rounded),
                        label: Text(l.libxUploadSend),
                      ),
                    if (_done) ...[
                      const SizedBox(height: 16),
                      Text(l.libxUploadDone, textAlign: TextAlign.center, style: tt.bodyMedium),
                      if (_doneBookId != null)
                        TextButton(
                          onPressed: () => showBookDetailSheet(context, '$_doneBookId'),
                          child: Text(l.libxUploadOpenBook),
                        ),
                    ],
                  ]),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
