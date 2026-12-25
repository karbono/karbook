import 'dart:async';
import 'expressive.dart';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'reader_frame.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/comic_offline.dart';
import '../services/comic_prefs.dart';
import '../services/download_service.dart';
import '../services/ebook_cache.dart';
import '../services/image_epub.dart';
import '../services/player_settings.dart';
import '../services/progress_sync_service.dart';
import '../services/ebook_annotation_service.dart';
import '../services/volume_key_service.dart';
import 'comic_page_views.dart';
import 'ebook_router.dart' show ebookExt, openEbookReader;
import 'overlay_toast.dart';
import 'adaptive_modal.dart';
import 'reader_dock.dart';
import '../utils/app_platform.dart';
import '../services/narration_service.dart';

const _imageExts = {'jpg', 'jpeg', 'png', 'webp', 'gif', 'bmp'};

/// Natural order for page file names, so "page2" comes before "page10".
int comicPageNameCompare(String a, String b) {
  final re = RegExp(r'\d+|\D+');
  final pa = re.allMatches(a.toLowerCase()).map((m) => m.group(0)!).toList();
  final pb = re.allMatches(b.toLowerCase()).map((m) => m.group(0)!).toList();
  for (var i = 0; i < pa.length && i < pb.length; i++) {
    final x = pa[i], y = pb[i];
    final xd = int.tryParse(x), yd = int.tryParse(y);
    final c = xd != null && yd != null ? xd.compareTo(yd) : x.compareTo(y);
    if (c != 0) return c;
  }
  return pa.length.compareTo(pb.length);
}

bool _isPageEntry(String name) {
  final parts = name.replaceAll('\\', '/').split('/');
  if (parts.any((p) => p.startsWith('.') || p == '__MACOSX')) return false;
  final dot = name.lastIndexOf('.');
  return dot > 0 && _imageExts.contains(name.substring(dot + 1).toLowerCase());
}

/// Unpacks a CBZ's page images into [dest] as 00000.jpg, 00001.png, ... in
/// reading order. Runs in a background isolate. Returns the page paths.
List<String> extractComicPages(List<String> args) {
  final src = args[0], dest = args[1];
  final input = InputFileStream(src);
  try {
    final archive = ZipDecoder().decodeStream(input);
    final entries = archive.files.where((f) => f.isFile && _isPageEntry(f.name)).toList()
      ..sort((a, b) => comicPageNameCompare(a.name, b.name));
    Directory(dest).createSync(recursive: true);
    final paths = <String>[];
    for (var i = 0; i < entries.length; i++) {
      final name = entries[i].name;
      final ext = name.substring(name.lastIndexOf('.') + 1).toLowerCase();
      final path = '$dest${AppPlatform.pathSeparator}${i.toString().padLeft(5, '0')}.$ext';
      final out = OutputFileStream(path);
      entries[i].writeContent(out);
      out.closeSync();
      paths.add(path);
    }
    File('$dest${AppPlatform.pathSeparator}.done').writeAsStringSync('${paths.length}');
    return paths;
  } finally {
    input.closeSync();
  }
}

/// Where a comic's pages come from: images unpacked on the phone, or pages
/// the server hands out one at a time (BookOrbit, which also opens CBR and
/// CB7 archives the phone can't).
abstract class _ComicPages {
  int get count;
  ImageProvider image(int index);
}

class _FilePages implements _ComicPages {
  final List<String> paths;
  _FilePages(this.paths);
  @override
  int get count => paths.length;
  @override
  ImageProvider image(int index) => FileImage(File(paths[index]));
}

class _ServerPages implements _ComicPages {
  final ApiService api;
  final String fileId;
  @override
  final int count;
  _ServerPages(this.api, this.fileId, this.count);
  @override
  ImageProvider image(int index) =>
      CachedNetworkImageProvider(api.comicPageUrl(fileId, index)!, headers: api.mediaHeaders);
}

/// Full-screen comic reader: page by page (one, or two side by side when
/// sideways) or one continuous strip, pinch or double-tap to zoom and drag to
/// pan, left to right or right to left (manga) per book. The page number is stored as the
/// ebookLocation, like the PDF reader, which is also what BookOrbit's own
/// comic reader saves.
class ComicReaderView extends StatefulWidget {
  final String itemId;
  final String title;
  final Map<String, dynamic> ebookFile;

  /// An EPUB made of page pictures, read here instead of the EPUB reader.
  /// Its position is saved as an EPUB location, so the book still opens at
  /// the same page wherever it's read as an EPUB.
  final File? imageEpub;

  const ComicReaderView({
    super.key,
    required this.itemId,
    required this.title,
    required this.ebookFile,
    this.imageEpub,
  });

  @override
  State<ComicReaderView> createState() => _ComicReaderViewState();
}

class _ComicReaderViewState extends State<ComicReaderView> with WidgetsBindingObserver {
  ApiService? _api;
  // A download made on another account reads from the phone, and neither its
  // place nor its bookmarks go to the server signed in now.
  bool _otherAccount = false;
  ({String location, double progress})? _otherSpot;
  ApiService? get _syncApi => _otherAccount ? null : _api;
  LibraryProvider? _lib;
  _ComicPages? _pages;
  // Image EPUB only: each page's EPUB position.
  List<String>? _cfis;

  // Bookmarks live on the phone for every comic. A picture EPUB on BookOrbit
  // also keeps them on the server, at each page's EPUB position.
  final _annotationService = EbookAnnotationService();
  List<EbookAnnotation> _bookmarks = [];
  PageController? _controller;
  final _strip = ComicStripController();
  // Which pairing [_controller] was made for.
  String _layout = '';
  List<List<int>> _spreads = const [];
  late final ComicPrefsStore _prefs;
  Map<String, String>? _next;
  bool _askedNext = false;
  bool _nextDismissed = false;
  bool _openingNext = false;
  // The strip's end is on screen.
  bool _stripAtEnd = false;
  String? _error;
  bool _loading = true;

  int _page = 1;
  ComicSettings get _settings => _prefs.settings;
  bool get _rtl => _settings.rtl;
  bool get _webtoon => _settings.mode == ComicMode.webtoon;
  bool _showControls = AppPlatform.isTv;
  double? _scrubPage;
  bool _opening = false;

  DateTime _lastSync = DateTime.fromMillisecondsSinceEpoch(0);
  int _lastSyncedPage = -1;
  int? _pendingPage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _api = context.read<AuthProvider>().apiService;
    _otherAccount = DownloadService().isFromOtherAccount(widget.itemId);
    _lib = context.read<LibraryProvider>();
    _lib?.setReaderQuiet(true);
    final ext = ebookExt(widget.ebookFile);
    final fileId = widget.ebookFile['ino'] as String?;
    // The server keeps these for comic files, not for picture EPUBs.
    final syncs = widget.imageEpub == null &&
        comicEbookFormats.contains(ext) &&
        (_syncApi?.isBookOrbit ?? false) &&
        int.tryParse(fileId ?? '') != null;
    _prefs = ComicPrefsStore(widget.itemId, server: syncs ? _syncApi : null, fileId: fileId);
    _volumeNav.attach();
  }

  // Opening reads the app's words, which initState is too early for.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_opening) return;
    _opening = true;
    _open();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) _flushProgress();
  }

  late final EreaderVolumeNav _volumeNav = EreaderVolumeNav(
    onPrev: () => _turn(-1),
    onNext: () => _turn(1),
  );

  @override
  void dispose() {
    _lib?.setReaderQuiet(false);
    WidgetsBinding.instance.removeObserver(this);
    _volumeNav.detach();
    _flushProgress();
    _controller?.dispose();
    super.dispose();
  }

  /// The saved page: the location when it is a page number, otherwise the
  /// progress fraction (a CBZ last read in the old reader saved neither).
  int _savedPage(int count) {
    final spot = _otherSpot;
    final data = spot != null
        ? {'ebookLocation': spot.location, 'ebookProgress': spot.progress}
        : (_otherAccount ? null : _lib?.getProgressData(widget.itemId));
    final cfis = _cfis;
    if (cfis != null) {
      final index = pageIndexForCfi(cfis, data?['ebookLocation'] as String?);
      if (index != null) return (index + 1).clamp(1, count);
    }
    final loc = int.tryParse((data?['ebookLocation'] as String?)?.trim() ?? '');
    if (loc != null && loc >= 1) return loc.clamp(1, count);
    final frac = (data?['ebookProgress'] as num?)?.toDouble() ?? 0;
    if (frac > 0 && frac < 1) return (frac * count).round().clamp(1, count);
    return 1;
  }

  Future<void> _open() async {
    final l = AppLocalizations.of(context)!;
    final ext = ebookExt(widget.ebookFile);
    final api = _api;
    final offline = _lib?.isOffline ?? true;
    try {
      await _prefs.load();
      if (!offline) {
        // A slow server applies its settings when they arrive.
        final synced = _prefs.sync().then((_) {
          if (mounted) setState(() {});
        }).catchError((Object e) => debugPrint('[Comic] preference sync failed: $e'));
        await synced.timeout(const Duration(seconds: 2), onTimeout: () {});
      }
      _ComicPages? pages;
      final imageEpub = widget.imageEpub;
      if (imageEpub != null) {
        pages = await _unpack(imageEpub, epub: true);
      } else if (ext == 'cbz' && await isEbookCached(widget.itemId, widget.ebookFile)) {
        pages = await _unpack(await ebookCacheFileFor(widget.itemId, widget.ebookFile));
      }
      final fileId = widget.ebookFile['ino'] as String?;
      ComicOfflinePages? kept;
      if (pages == null && imageEpub == null && fileId != null && !kIsWeb && (ext == 'cbr' || ext == 'cb7')) {
        kept = readComicPages(await comicPagesDir(widget.itemId), fileId);
        final version = ebookFileVersion(widget.ebookFile);
        if (kept != null && (offline || version == null || kept.version == version)) {
          pages = _FilePages(kept.paths);
        }
      }
      if (pages == null && imageEpub == null && api != null && fileId != null && !offline) {
        final count = await api.comicPageCount(fileId);
        if (count != null && count > 0) {
          pages = _ServerPages(api, fileId, count);
          // A download from before pages were kept gets them now.
          final downloads = DownloadService();
          if (!_otherAccount && (downloads.isDownloaded(widget.itemId) || downloads.keptEbook(widget.itemId) != null)) {
            unawaited(keepComicPagesOffline(api, widget.itemId, widget.ebookFile)
                .catchError((Object e) => debugPrint('[Comic] pages not kept: $e')));
          }
        }
      }
      // An older copy beats none.
      if (pages == null && kept != null) pages = _FilePages(kept.paths);
      if (pages == null && ext == 'cbz' && api != null && !offline) {
        pages = await _unpack(await NarrationService.instance.readerFile(api, widget.itemId, widget.ebookFile, widget.title));
      }
      if (!mounted) return;
      if (pages == null) {
        setState(() {
          _error = ext == 'cbz' ? l.noEbookFileFound : l.comicNeedsConnection;
          _loading = false;
        });
        return;
      }
      if (pages.count == 0) {
        setState(() {
          _error = l.comicNoPages;
          _loading = false;
        });
        return;
      }
      if (_otherAccount) {
        _otherSpot = await DownloadService().otherAccountReadingSpot(widget.itemId);
      } else {
        await _pullServerPosition();
        final saved = _lib?.getProgressData(widget.itemId);
        if ((saved?['ebookLocation'] as String? ?? '').isEmpty &&
            ((saved?['ebookProgress'] as num?) ?? 0) <= 0) {
          _otherSpot = await DownloadService().otherAccountReadingSpot(widget.itemId);
        }
      }
      if (!mounted) return;
      final start = _savedPage(pages.count);
      setState(() {
        _pages = pages;
        _page = start;
        _loading = false;
      });
      _precacheAround(start - 1);
      unawaited(_loadBookmarks());
    } catch (e) {
      debugPrint('[Comic] open failed: $e');
      if (mounted) setState(() { _error = l.comicOpenFailed; _loading = false; });
    }
  }

  /// Unpacks a CBZ into a scratch folder once per file version, keeping the
  /// three most recent comics so the cache doesn't grow without end.
  Future<_ComicPages> _unpack(File archive, {bool epub = false}) async {
    final root = Directory('${(await getTemporaryDirectory()).path}/comic_pages');
    final dest = Directory('${root.path}/${widget.itemId}_${await archive.length()}${epub ? '_epub$imageEpubScanVersion' : ''}');
    final done = File('${dest.path}/.done');
    List<String> paths;
    if (done.existsSync()) {
      paths = dest
          .listSync()
          .whereType<File>()
          .map((f) => f.path)
          .where((p) => !p.endsWith('.done') && !p.endsWith('.cfis'))
          .toList()
        ..sort();
    } else {
      if (dest.existsSync()) dest.deleteSync(recursive: true);
      paths = await compute(epub ? extractImageEpubPages : extractComicPages, [archive.path, dest.path]);
    }
    if (epub) {
      final cfiFile = File('${dest.path}/.cfis');
      final raw = cfiFile.existsSync() ? cfiFile.readAsStringSync().trim() : '';
      final cfis = raw.isEmpty ? <String>[] : const LineSplitter().convert(raw);
      _cfis = cfis.length == paths.length ? cfis : null;
    }
    try {
      done.setLastModifiedSync(DateTime.now());
      DateTime opened(Directory d) {
        final marker = File('${d.path}/.done');
        return marker.existsSync() ? marker.lastModifiedSync() : d.statSync().modified;
      }
      final others = root.listSync().whereType<Directory>().where((d) => d.path != dest.path).toList()
        ..sort((a, b) => opened(b).compareTo(opened(a)));
      for (final old in others.skip(2)) {
        old.deleteSync(recursive: true);
      }
    } catch (_) {}
    return _FilePages(paths);
  }

  /// Takes the server's page when it differs from the phone's (read on the
  /// web or another device; a BookOrbit library refresh carries no page). A
  /// page this phone hasn't sent yet wins, and a slow server keeps the phone's.
  Future<void> _pullServerPosition() async {
    final api = _syncApi;
    final lib = _lib;
    if (api == null || lib == null || lib.isOffline) return;
    try {
      final pending = await ProgressSyncService().getPendingEbookProgress();
      if (pending.containsKey(widget.itemId)) return;
      final server = await api
          .getItemProgress(widget.itemId)
          .timeout(const Duration(seconds: 3), onTimeout: () => null);
      final loc = server?['ebookLocation'] as String?;
      if (loc == null || loc.isEmpty) return;
      final local = lib.getProgressData(widget.itemId);
      if (local?['ebookLocation'] == loc) return;
      final progress = (server!['ebookProgress'] as num?)?.toDouble() ??
          (local?['ebookProgress'] as num?)?.toDouble() ??
          0;
      debugPrint('[Comic] taking the server position item=${widget.itemId}');
      lib.applyLocalEbookProgress(widget.itemId, location: loc, progress: progress);
    } catch (e) {
      debugPrint('[Comic] server position check failed: $e');
    }
  }

  bool get _serverBookmarks => _cfis != null && (_syncApi?.isBookOrbit ?? false);

  /// What a bookmark on [page] is saved as: the page's EPUB position for a
  /// picture EPUB, otherwise the page number.
  String _pageKey(int page) {
    final cfis = _cfis;
    return cfis != null && page <= cfis.length ? cfis[page - 1] : 'page:$page';
  }

  /// The page a bookmark is on. A picture EPUB's bookmarks can come from any
  /// EPUB reader, so they're matched by position, not by exact text.
  int? _pageOf(EbookAnnotation b) {
    if (b.cfi.startsWith('page:')) return int.tryParse(b.cfi.substring(5));
    final cfis = _cfis;
    if (cfis == null) return null;
    final index = pageIndexForCfi(cfis, b.cfi);
    return index == null ? null : index + 1;
  }

  List<EbookAnnotation> _bookmarksOn(int page) => _bookmarks.where((b) => _pageOf(b) == page).toList();

  /// The pages on screen, from 1: both of a double spread.
  List<int> get _visiblePages {
    if (_webtoon || _spreads.isEmpty) return [_page];
    return [for (final i in _spreads[comicSpreadOf(_spreads, _page - 1)]) i + 1];
  }

  bool get _marked => _visiblePages.any((p) => _bookmarksOn(p).isNotEmpty);

  bool get _atEnd {
    final count = _pages?.count ?? 0;
    return count > 0 && (_webtoon ? _stripAtEnd : _visiblePages.contains(count));
  }

  Future<void> _loadBookmarks() async {
    final local = await _annotationService.getBookmarks(widget.itemId);
    if (mounted) setState(() => _bookmarks = local);
    if (_serverBookmarks && !(_lib?.isOffline ?? true)) await _syncBookmarks();
  }

  /// Squares the phone's bookmarks with BookOrbit's: ones deleted elsewhere
  /// go, ones made here offline are sent, ones made elsewhere arrive.
  Future<void> _syncBookmarks() async {
    final api = _syncApi;
    if (api == null) return;
    final server = await api.ebookBookmarks(widget.itemId);
    if (server == null) return;
    final serverIds = {for (final s in server) s['id'] as String};
    var local = await _annotationService.getBookmarks(widget.itemId);
    for (final b in local) {
      final sid = b.serverId;
      if (sid != null && !serverIds.contains(sid)) {
        await _annotationService.delete(itemId: widget.itemId, annotationId: b.id);
      } else if (sid == null && b.cfi.startsWith('epubcfi(')) {
        final page = _pageOf(b);
        final id = await api.addEbookBookmark(widget.itemId,
            cfi: b.cfi, title: _bookmarkTitle(page ?? 1));
        if (id != null) {
          await _annotationService.setServerId(itemId: widget.itemId, annotationId: b.id, serverId: id);
        }
      }
    }
    local = await _annotationService.getBookmarks(widget.itemId);
    final known = {for (final b in local) b.serverId};
    for (final s in server) {
      if (known.contains(s['id'])) continue;
      await _annotationService.addBookmark(
        itemId: widget.itemId,
        cfi: s['cfi'] as String,
        note: s['note'] as String?,
        chapter: s['title'] as String?,
        serverId: s['id'] as String,
      );
    }
    final fresh = await _annotationService.getBookmarks(widget.itemId);
    if (mounted) setState(() => _bookmarks = fresh);
  }

  String _bookmarkTitle(int page) => AppLocalizations.of(context)!.comicPageNumber(page);

  /// Removes [b] here and, when the server keeps it, there first: a bookmark
  /// only removed here would come back with the next sync.
  Future<bool> _removeBookmark(EbookAnnotation b) async {
    final sid = b.serverId;
    final api = _api;
    if (sid != null && api != null && _serverBookmarks) {
      if (!await api.deleteEbookBookmark(widget.itemId, sid)) {
        if (mounted) {
          showOverlayToast(context, AppLocalizations.of(context)!.comicBookmarkRemoveFailed,
              icon: Icons.cloud_off_rounded);
        }
        return false;
      }
    }
    await _annotationService.delete(itemId: widget.itemId, annotationId: b.id);
    _bookmarks.removeWhere((x) => x.id == b.id);
    return true;
  }

  Future<void> _toggleBookmark() async {
    final l = AppLocalizations.of(context)!;
    final page = _page;
    final here = [for (final p in _visiblePages) ..._bookmarksOn(p)];
    if (here.isNotEmpty) {
      for (final b in here) {
        await _removeBookmark(b);
      }
    } else {
      final key = _pageKey(page);
      final api = _api;
      final serverId = _serverBookmarks && api != null
          ? await api.addEbookBookmark(widget.itemId, cfi: key, title: _bookmarkTitle(page))
          : null;
      final added = await _annotationService.addBookmark(itemId: widget.itemId, cfi: key, serverId: serverId);
      _bookmarks.insert(0, added);
      if (mounted) showOverlayToast(context, l.bookmarkAdded, icon: Icons.bookmark_rounded);
    }
    if (mounted) setState(() {});
  }

  void _showBookmarks() {
    final l = AppLocalizations.of(context)!;
    showAppSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        final cs = Theme.of(ctx).colorScheme;
        final tt = Theme.of(ctx).textTheme;
        final marks = [
          for (final b in _bookmarks)
            if (_pageOf(b) != null) (bookmark: b, page: _pageOf(b)!),
        ]..sort((a, b) => a.page.compareTo(b.page));
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.6),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                child: Text(l.readerBookmarks(marks.length),
                    style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              ),
              if (marks.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: Text(l.readerNoBookmarks, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                )
              else
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final m in marks)
                        Dismissible(
                          key: ValueKey(m.bookmark.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 16),
                            color: cs.error,
                            child: Icon(Icons.delete_rounded, color: cs.onError),
                          ),
                          confirmDismiss: (_) => _removeBookmark(m.bookmark),
                          onDismissed: (_) {
                            setSheet(() {});
                            if (mounted) setState(() {});
                          },
                          child: ListTile(
                            leading: Icon(Icons.bookmark_rounded, color: cs.primary),
                            title: Text(m.bookmark.note ?? _bookmarkTitle(m.page),
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                            subtitle: m.bookmark.note != null
                                ? Text(_bookmarkTitle(m.page),
                                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))
                                : null,
                            dense: true,
                            onTap: () {
                              Navigator.pop(ctx);
                              _goToPage(m.page);
                            },
                          ),
                        ),
                    ],
                  ),
                ),
            ]),
          ),
        );
      }),
    );
  }

  void _precacheAround(int index) {
    final pages = _pages;
    if (pages == null || !mounted) return;
    for (final i in [index + 1, index + 2, if (_settings.doublePage) ...[index + 3, index - 2], index - 1]) {
      if (i >= 0 && i < pages.count) {
        precacheImage(pages.image(i), context).catchError((_) {});
      }
    }
  }

  void _moveTo(int page) {
    setState(() => _page = page);
    _precacheAround(page - 1);
    _noteProgress();
  }

  /// The place to save: the page on screen, or the last one once it shows, so
  /// a book read to the end counts as finished.
  void _noteProgress() {
    final count = _pages?.count ?? 0;
    if (count <= 0) return;
    _pendingPage = _atEnd ? count : _page;
    if (DateTime.now().difference(_lastSync).inSeconds >= 10) _flushProgress();
    if (_atEnd) unawaited(_askNext());
  }

  void _onSpreadChanged(int index) {
    if (index >= 0 && index < _spreads.length) _moveTo(_spreads[index].first + 1);
  }

  void _onStripEnd(bool atEnd) {
    if (atEnd == _stripAtEnd) return;
    setState(() => _stripAtEnd = atEnd);
    _noteProgress();
  }

  void _goToPage(int page) {
    final count = _pages?.count ?? 0;
    if (count <= 0) return;
    final target = page.clamp(1, count);
    if (_webtoon) {
      _stripAtEnd = false;
      _strip.jumpTo(target - 1);
      _moveTo(target);
    } else {
      final c = _controller;
      if (c == null || !c.hasClients) return;
      final spread = comicSpreadOf(_spreads, target - 1);
      if (spread == c.page?.round()) {
        _moveTo(target);
      } else {
        c.jumpToPage(spread);
      }
    }
  }

  /// Makes the controller for the pairing in force, kept on the same page
  /// when the phone turns or the settings change.
  void _layoutSpreads(int count, bool doublePage) {
    final settings = _settings;
    final layout = settings.mode == ComicMode.webtoon ? 'strip' : '$doublePage ${doublePage && settings.shift}';
    if (layout == _layout) return;
    _layout = layout;
    _spreads = comicSpreads(count, doublePage: doublePage, shift: settings.shift);
    final old = _controller;
    _controller = settings.mode == ComicMode.webtoon
        ? null
        : PageController(initialPage: comicSpreadOf(_spreads, _page - 1));
    _stripAtEnd = false;
    if (old != null) WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
    // Opened or turned onto the last page: that counts as reaching it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _atEnd) _noteProgress();
    });
  }

  Future<void> _askNext() async {
    final api = _syncApi;
    if (_askedNext || api == null || (_lib?.isOffline ?? true)) return;
    _askedNext = true;
    final next = await api.nextComicInSeries(widget.itemId);
    if (mounted) setState(() => _next = next);
  }

  Future<void> _openNext() async {
    final next = _next;
    final api = _api;
    if (next == null || api == null || _openingNext) return;
    setState(() => _openingNext = true);
    final navigator = Navigator.of(context, rootNavigator: true);
    Map<String, dynamic>? item;
    try {
      item = await api.getLibraryItem(next['id']!).timeout(const Duration(seconds: 15));
    } catch (e) {
      debugPrint('[Comic] next book not read: $e');
    }
    if (!mounted) return;
    if (item == null) {
      setState(() => _openingNext = false);
      showOverlayToast(context, AppLocalizations.of(context)!.comicNextFailed, icon: Icons.cloud_off_rounded);
      return;
    }
    final media = item['media'] as Map<String, dynamic>?;
    final files = [media?['ebookFile'], ...(item['libraryFiles'] as List<dynamic>? ?? const [])];
    final file = files.whereType<Map<String, dynamic>>().where((f) => f['ino'] == next['fileId']).firstOrNull ??
        {
          'ino': next['fileId'],
          'ebookFormat': next['format'],
          'metadata': {'filename': '${next['id']}.${next['format']}'},
        };
    final title = next['title']!.isNotEmpty ? next['title']! : widget.title;
    final root = navigator.context;
    final route = ModalRoute.of(context)!;
    navigator.pop();
    // This reader lets go of the volume keys and wakes the library as it goes
    // away, which must not happen after the next one has taken them.
    await route.completed;
    await WidgetsBinding.instance.endOfFrame;
    if (!root.mounted) return;
    unawaited(openEbookReader(root, itemId: next['id']!, title: title, ebookFile: file));
  }

  void _flushProgress() {
    final page = _pendingPage;
    final api = _syncApi;
    final count = _pages?.count ?? 0;
    if (page == null || count <= 0 || page == _lastSyncedPage) return;
    if (api == null && !_otherAccount) return;
    final frac = (page / count).clamp(0.0, 1.0);
    final cfis = _cfis;
    final location = cfis != null && page <= cfis.length ? cfis[page - 1] : '$page';
    if (api == null) {
      unawaited(DownloadService().saveOtherAccountReadingSpot(widget.itemId, location, frac));
    } else {
      ProgressSyncService().pushEbookProgress(api, widget.itemId, location: location, progress: frac);
      _lib?.applyLocalEbookProgress(widget.itemId, location: location, progress: frac);
    }
    _lastSync = DateTime.now();
    _lastSyncedPage = page;
    _pendingPage = null;
  }

  /// [delta] in reading order: +1 is the next page whichever way it reads.
  void _turn(int delta) {
    if (_pages == null) return;
    final still = PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    if (_webtoon) return _strip.scrollBy(delta, animate: !still);
    final c = _controller;
    if (c == null || !c.hasClients) return;
    final now = comicSpreadOf(_spreads, _page - 1);
    final target = (now + delta).clamp(0, _spreads.length - 1);
    if (target == now) return;
    if (still) return c.jumpToPage(target);
    c.animateToPage(target, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
  }

  /// Edges turn the page (mirrored when reading right to left), the middle
  /// shows or hides the controls. In the strip it is top and bottom.
  void _onPageTap(TapUpDetails d) {
    final size = MediaQuery.sizeOf(context);
    final at = _webtoon ? d.globalPosition.dy / size.height : d.globalPosition.dx / size.width;
    final forward = !_webtoon && _rtl ? -1 : 1;
    if (at < 0.3) {
      _turn(-forward);
    } else if (at > 0.7) {
      _turn(forward);
    } else {
      setState(() => _showControls = !_showControls);
    }
  }

  void _apply(Future<void> Function() change) {
    unawaited(change().catchError((Object e) => debugPrint('[Comic] preference not saved: $e')));
    setState(() {});
  }

  void _showSettings() {
    showAppSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        final l = AppLocalizations.of(ctx)!;
        final tt = Theme.of(ctx).textTheme;
        final s = _settings;
        final strip = s.mode == ComicMode.webtoon;
        void change(Future<void> Function() save) {
          if (!mounted) return;
          _apply(save);
          setSheet(() {});
        }

        Widget heading(String text) => Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
              child: Text(text, style: tt.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            );
        Widget choices<T>(List<(T, String)> options, T selected, Map<String, String> Function(T) value) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Wrap(spacing: 8, runSpacing: 8, children: [
                for (final (v, label) in options)
                  ChoiceChip(
                    label: Text(label),
                    selected: v == selected,
                    onSelected: (_) => change(() => _prefs.setForBook(value(v))),
                  ),
              ]),
            );
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.8),
            child: SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(l.comicViewSettingsTitle, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                ),
                heading(l.comicModeTitle),
                choices<ComicMode>([(ComicMode.paged, l.comicModePaged), (ComicMode.webtoon, l.comicModeWebtoon)],
                    s.mode, ComicSettings.modeValue),
                heading(l.comicFitTitle),
                // A strip is never narrowed to fit a whole page: that is width.
                choices<ComicFit>([
                  if (!strip) (ComicFit.page, l.comicFitPage),
                  (ComicFit.width, l.comicFitWidth),
                  (ComicFit.height, l.comicFitHeight),
                  (ComicFit.original, l.comicFitOriginal),
                ], strip && s.fit == ComicFit.page ? ComicFit.width : s.fit, ComicSettings.fitValue),
                if (!strip) ...[
                  heading(l.comicReadingDirection),
                  choices<bool>([(false, l.comicLeftToRight), (true, l.comicRightToLeft)], s.rtl, ComicSettings.rtlValue),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                    title: Text(l.comicDoublePage),
                    subtitle: Text(l.comicDoublePageHint),
                    value: s.doublePage,
                    onChanged: (v) => change(() => _prefs.setForBook(ComicSettings.doubleValue(v))),
                  ),
                  if (s.doublePage)
                    SwitchListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                      title: Text(l.comicShiftPages),
                      subtitle: Text(l.comicShiftPagesHint),
                      value: s.shift,
                      onChanged: (v) => change(() => _prefs.setForBook(ComicSettings.shiftValue(v))),
                    ),
                ],
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Wrap(spacing: 8, children: [
                    TextButton.icon(
                      icon: const Icon(Icons.done_all_rounded),
                      label: Text(l.comicSaveAsDefault),
                      onPressed: () {
                        change(_prefs.saveAsDefault);
                        Navigator.pop(ctx);
                        showOverlayToast(context, l.comicSavedAsDefault, icon: Icons.done_all_rounded);
                      },
                    ),
                    TextButton.icon(
                      icon: const Icon(Icons.restart_alt_rounded),
                      label: Text(l.comicResetBook),
                      onPressed: () => change(_prefs.resetBook),
                    ),
                  ]),
                ),
              ]),
            ),
          ),
        );
      }),
    );
  }

  Widget _nextCard(AppLocalizations l) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ReaderPanel(
              bg: Colors.black,
              fg: Colors.white,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 12, 10),
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text(l.comicNextInSeries, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 2),
                  Text(_next!['title']!.isEmpty ? widget.title : _next!['title']!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 8),
                  Wrap(alignment: WrapAlignment.end, spacing: 8, children: [
                    TextButton(
                      style: TextButton.styleFrom(foregroundColor: Colors.white70),
                      onPressed: () => setState(() => _nextDismissed = true),
                      child: Text(l.comicNextDismiss),
                    ),
                    FilledButton(
                      autofocus: AppPlatform.isTv,
                      onPressed: _openingNext ? null : _openNext,
                      child: Text(l.comicReadNext),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final tt = Theme.of(context).textTheme;
    final pages = _pages;

    Widget body;
    if (_loading) {
      body = const Center(child: AdaptiveSpinner(color: Colors.white70));
    } else if (_error != null || pages == null) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(_error ?? l.noEbookFileFound,
              textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
        ),
      );
    } else {
      final size = MediaQuery.sizeOf(context);
      final settings = _settings;
      _layoutSpreads(pages.count, !_webtoon && settings.doublePage && size.width > size.height);
      final shownPage = (_scrubPage?.round() ?? _page).clamp(1, pages.count);
      final controller = _controller;
      body = Stack(children: [
        Positioned.fill(
          child: controller == null
              ? ComicStrip(
                  controller: _strip,
                  itemCount: pages.count,
                  imageFor: pages.image,
                  initialPage: _page - 1,
                  fit: settings.fit,
                  onPageChanged: (i) => _moveTo(i + 1),
                  onEndChanged: _onStripEnd,
                  onTap: _onPageTap,
                )
              : ComicPager(
                  key: ValueKey(_layout),
                  controller: controller,
                  spreads: _spreads,
                  imageFor: pages.image,
                  reverse: _rtl,
                  fit: settings.fit,
                  onPageChanged: _onSpreadChanged,
                  onTap: _onPageTap,
                  onEdgeSwipe: (left) => _turn(left != _rtl ? 1 : -1),
                ),
        ),
        if (!AppPlatform.isTv) ...[
          Positioned(top: 0, left: 0, right: 0, child: _topBar(l, pages.count, shownPage)),
          Positioned(left: 0, right: 0, bottom: 0, child: _controls(l, pages.count)),
        ],
        // On a TV the controls stay bars along the edges for the remote.
        if (AppPlatform.isTv)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _bar(
            top: true,
            child: Row(children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                child: Text(widget.title,
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.titleSmall?.copyWith(color: Colors.white)),
              ),
              IconButton(
                tooltip: l.addBookmark,
                icon: Icon(
                  _marked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: Colors.white,
                ),
                onPressed: _toggleBookmark,
              ),
              IconButton(
                tooltip: l.bookmarks,
                icon: const Icon(Icons.bookmarks_outlined, color: Colors.white),
                onPressed: _showBookmarks,
              ),
              IconButton(
                tooltip: l.comicViewSettingsTitle,
                icon: const Icon(Icons.tune_rounded, color: Colors.white),
                onPressed: _showSettings,
              ),
            ]),
          ),
        ),
        if (AppPlatform.isTv)
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: _bar(
            top: false,
            child: Row(children: [
              Text('$shownPage / ${pages.count}', style: tt.bodySmall?.copyWith(color: Colors.white70)),
              Expanded(child: _slider(pages.count) ?? const SizedBox.shrink()),
            ]),
          ),
        ),
        if (_atEnd && _next != null && !_nextDismissed && !_showControls)
          Align(alignment: Alignment.bottomCenter, child: _nextCard(l)),
      ]);
    }
    final page = Scaffold(backgroundColor: Colors.black, body: body);
    return AppPlatform.isTv ? page : ReaderEscapeCloses(child: page);
  }

  // The E-ink accent is black, lost on these dark bars.
  Color get _accent => PlayerSettings.einkMode ? Colors.white : Theme.of(context).colorScheme.primary;

  Widget? _slider(int count) {
    if (count <= 1) return null;
    return Directionality(
      textDirection: _rtl && !_webtoon ? TextDirection.rtl : TextDirection.ltr,
      child: Slider(
        activeColor: PlayerSettings.einkMode ? Colors.white : null,
        inactiveColor: PlayerSettings.einkMode ? Colors.white54 : null,
        min: 1,
        max: count.toDouble(),
        divisions: count - 1,
        value: (_scrubPage ?? _page.toDouble()).clamp(1, count.toDouble()),
        onChanged: (v) => setState(() => _scrubPage = v),
        onChangeEnd: (v) {
          setState(() => _scrubPage = null);
          _goToPage(v.round());
        },
      ),
    );
  }

  Widget _topBar(AppLocalizations l, int count, int shownPage) {
    final marked = _marked;
    return ReaderTopBar(
      shown: _showControls,
      bg: Colors.black,
      fg: Colors.white,
      accent: _accent,
      title: widget.title,
      onClose: () => Navigator.pop(context),
      progress: shownPage / count,
      place: '$shownPage / $count',
      actions: [
        ReaderDisplayButton(color: Colors.white),
        ReaderTopBar.button(
          icon: marked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          tooltip: l.addBookmark,
          onPressed: _toggleBookmark,
          color: marked ? _accent : Colors.white,
        ),
      ],
    );
  }

  Widget _controls(AppLocalizations l, int count) => ReaderControls(
        shown: _showControls,
        bg: Colors.black,
        fg: Colors.white,
        onHide: () => setState(() => _showControls = false),
        top: _slider(count),
        tools: [
          ReaderPanelTool(
            icon: Icons.bookmarks_outlined,
            label: l.bookmarks,
            onTap: _showBookmarks,
            fg: Colors.white,
            accent: _accent,
          ),
          ReaderPanelTool(
            icon: Icons.tune_rounded,
            label: l.comicViewSettings,
            onTap: _showSettings,
            fg: Colors.white,
            accent: _accent,
          ),
        ],
      );

  Widget _bar({required bool top, required Widget child}) => ReaderEdgeBar(
        top: top,
        shown: _showControls,
        bg: Colors.black.withValues(alpha: 0.85),
        fg: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: top ? 4 : 16, vertical: top ? 4 : 8),
        child: child,
      );
}
