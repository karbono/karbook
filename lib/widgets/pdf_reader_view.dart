import 'dart:async';
import 'dart:io';
import 'expressive.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:provider/provider.dart';
import 'reader_frame.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../services/download_service.dart';
import '../services/ebook_annotation_service.dart';
import '../services/pdf_reader_logic.dart';
import '../services/player_settings.dart';
import '../services/progress_sync_service.dart';
import '../services/scoped_prefs.dart';
import '../services/volume_key_service.dart';
import 'adaptive_modal.dart';
import 'open_at_row.dart';
import 'overlay_toast.dart';
import 'reader_dock.dart';
import 'tints.dart';
import '../services/narration_service.dart';
import '../utils/app_platform.dart';

/// pdfrx compares size delegates by value, so this has to be a top-level
/// function: the layout is in screen units and 1 is always the chosen fit.
double _unitZoom(PdfDocument document, PdfViewerController controller, double fit, double cover) => 1;

/// Full-screen PDF reader. PDFs are fixed-layout, so this is deliberately
/// simpler than the EPUB reader (no font/margin reflow): continuous or paged
/// reading, search, page colors, bookmarks, an outline-as-chapters sheet,
/// resume and progress sync. Page number is stored as the ebookLocation, the
/// same field the EPUB reader uses for its CFI.
class PdfReaderView extends StatefulWidget {
  final String itemId;
  final String title;
  final Map<String, dynamic> ebookFile;

  const PdfReaderView({
    super.key,
    required this.itemId,
    required this.title,
    required this.ebookFile,
  });

  @override
  State<PdfReaderView> createState() => _PdfReaderViewState();
}

class _PdfReaderViewState extends State<PdfReaderView> with WidgetsBindingObserver {
  final _controller = PdfViewerController();
  ApiService? _api;
  LibraryProvider? _lib;
  File? _file;
  String? _error;
  bool _loading = true;

  int _initialPage = 1;
  int _page = 1;
  int _pageCount = 0;
  List<PdfOutlineNode> _outline = [];
  bool _showControls = AppPlatform.isTv;

  static const _prefsKey = 'pdf_reader_prefs';
  PdfReaderPrefs _prefs = const PdfReaderPrefs();
  Size _view = Size.zero;
  List<List<int>> _rows = const [];
  bool _zoomed = false;
  final _password = PdfPasswordAttempts();

  // The finger that may turn a page in paged mode.
  ({int pointer, Offset at, Duration time})? _swipe;
  final _pointers = <int>{};

  PdfTextSearcher? _searcher;
  final _query = TextEditingController();
  bool _searching = false;
  bool _jumpToFirstMatch = false;

  final _annotations = EbookAnnotationService();
  List<EbookAnnotation> _bookmarks = [];
  // A download made on another account keeps its bookmarks off this server.
  bool _otherAccount = false;

  String get _fileId => '${widget.ebookFile['ino'] ?? ''}';

  // Progress sync throttling - same gentle cadence as the EPUB reader.
  DateTime _lastSync = DateTime.fromMillisecondsSinceEpoch(0);
  int _lastSyncedPage = -1;
  int? _pendingPage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _api = context.read<AuthProvider>().apiService;
    _lib = context.read<LibraryProvider>();
    _lib?.setReaderQuiet(true);
    _otherAccount = DownloadService().isFromOtherAccount(widget.itemId);
    _controller.addListener(_onViewMoved);
    _loadInitialPage();
    _open();
    _volumeNav.attach();
  }

  // Flush on background so an OS kill can't lose the last pages read.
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
    _searchFocus.dispose();
    _lib?.setReaderQuiet(false);
    WidgetsBinding.instance.removeObserver(this);
    _volumeNav.detach();
    _flushProgress();
    _controller.removeListener(_onViewMoved);
    _searcher?.dispose();
    _query.dispose();
    super.dispose();
  }

  void _loadInitialPage() {
    final lib = context.read<LibraryProvider>();
    final loc = lib.getProgressData(widget.itemId)?['ebookLocation'] as String?;
    final p = int.tryParse(loc?.trim() ?? '');
    if (p != null && p >= 1) {
      _initialPage = p;
      _page = p;
    }
  }

  Future<void> _open() async {
    // Read before anything is drawn, so the page never jumps between looks.
    try {
      _prefs = PdfReaderPrefs.decode(await ScopedPrefs.getString(_prefsKey));
    } catch (e) {
      debugPrint('[Pdf] preferences not read: $e');
    }
    if (!mounted) return;
    try {
      final api = _api;
      if (api == null) {
        setState(() { _error = AppLocalizations.of(context)!.bookmarksNotConnected; _loading = false; });
        return;
      }
      final f = await NarrationService.instance.readerFile(api, widget.itemId, widget.ebookFile, widget.title);
      if (!mounted) return;
      setState(() { _file = f; _loading = false; });
      unawaited(_loadBookmarks());
    } catch (e) {
      debugPrint('[Pdf] open failed: $e');
      if (mounted) setState(() { _error = AppLocalizations.of(context)!.pdfxOpenFailed; _loading = false; });
    }
  }

  void _onPageChanged(int? page) {
    if (page == null || !mounted) return;
    setState(() => _page = page);
    _pendingPage = page;
    if (DateTime.now().difference(_lastSync).inSeconds >= 10) _flushProgress();
  }

  void _flushProgress() {
    final page = _pendingPage;
    final api = _api;
    if (page == null || api == null || _pageCount <= 0 || page == _lastSyncedPage) return;
    // Both pages of a spread are read, so the last one counts as the end.
    final frac = (_lastOfRow(page) / _pageCount).clamp(0.0, 1.0);
    ProgressSyncService().pushEbookProgress(api, widget.itemId, location: '$page', progress: frac);
    _lib?.applyLocalEbookProgress(widget.itemId, location: '$page', progress: frac);
    _lastSync = DateTime.now();
    _lastSyncedPage = page;
    _pendingPage = null;
  }

  void _toggleControls() => setState(() => _showControls = !_showControls);

  // ── Layout and movement ──

  bool get _spreadNow => _prefs.spread && _view.width > _view.height;

  int _lastOfRow(int page) =>
      _rows.isEmpty ? page : _rows[pdfRowOf(_rows, page - 1)].last + 1;

  PdfPageLayout _layout(List<PdfPage> pages, PdfViewerParams params) {
    final r = pdfLayout(
      pages: [for (final p in pages) Size(p.width, p.height)],
      view: _view,
      paged: _prefs.paged,
      fitWidth: _prefs.fitWidth,
      spread: _spreadNow,
      margin: params.margin,
    );
    _rows = r.rows;
    return PdfPageLayout(pageLayouts: r.pages, documentSize: r.document);
  }

  /// Shows [page], or centers on [focus] (a spot in the document) within it.
  Future<void> _goTo(int page, {Rect? focus, bool animate = true}) async {
    final c = _controller;
    if (!c.isReady || _rows.isEmpty) return;
    final rects = c.layout.pageLayouts;
    final p = page.clamp(1, rects.length);
    final rowIndex = pdfRowOf(_rows, p - 1);
    final row = _rows[rowIndex];
    final rowRect = row.map((i) => rects[i]).reduce((a, b) => a.expandToInclude(b));
    final margin = c.params.margin;
    final view = c.viewSize;
    final zoom = _prefs.paged ? 1.0 : c.currentZoom;
    final height = view.height / zoom;
    var top = rowRect.top - margin;
    if (_prefs.paged && rowRect.height + margin * 2 <= view.height) {
      top = 0;
    } else if (focus != null) {
      top = focus.center.dy - height / 2;
      if (_prefs.paged) {
        top = top.clamp(rowRect.top - margin, rowRect.bottom + margin - height).toDouble();
      }
    }
    final x = _prefs.paged
        ? (rowIndex + 0.5) * view.width
        : (zoom > 1.01 ? (focus ?? rowRect).center.dx : c.layout.documentSize.width / 2);
    final still = !animate || PlayerSettings.einkMode || MediaQuery.disableAnimationsOf(context);
    await c.goTo(
      c.calcMatrixFor(Offset(x, top + height / 2), zoom: zoom),
      duration: still ? Duration.zero : const Duration(milliseconds: 200),
    );
    if (mounted && c.isReady) c.setCurrentPageNumber(row.first + 1);
  }

  /// Once pdfrx has laid the pages out again, goes back to [page].
  void _realign(int page) {
    Future.delayed(const Duration(milliseconds: 60), () {
      if (mounted) _goTo(page, animate: false);
    });
  }

  void _turn(int delta) {
    if (_rows.isEmpty) return;
    final at = pdfRowOf(_rows, _page - 1);
    final to = (at + delta).clamp(0, _rows.length - 1);
    if (to != at) _goTo(_rows[to].first + 1);
  }

  void _onViewMoved() {
    if (!mounted || !_controller.isReady) return;
    final zoomed = _controller.currentZoom > 1.01;
    if (zoomed != _zoomed) {
      // The controller also moves during layout, where setState is refused.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _zoomed = zoomed);
      });
      WidgetsBinding.instance.scheduleFrame();
    }
  }

  void _onPointerDown(PointerDownEvent e) {
    _pointers.add(e.pointer);
    final touch = e.kind == PointerDeviceKind.touch || e.kind == PointerDeviceKind.stylus;
    _swipe = _prefs.paged && !_zoomed && touch && _pointers.length == 1
        ? (pointer: e.pointer, at: e.position, time: e.timeStamp)
        : null;
  }

  void _onPointerEnd(PointerEvent e) {
    _pointers.remove(e.pointer);
    final start = _swipe;
    if (start == null || start.pointer != e.pointer) return;
    _swipe = null;
    if (e is! PointerUpEvent || _zoomed) return;
    final d = e.position - start.at;
    // A slow drag is a text selection, not a page turn.
    if (e.timeStamp - start.time > const Duration(milliseconds: 600)) return;
    if (d.dx.abs() < 50 || d.dx.abs() < d.dy.abs() * 1.5) return;
    _turn(d.dx < 0 ? 1 : -1);
  }

  // A pinch back to the fit can leave the page off its slot.
  void _onInteractionEnd(ScaleEndDetails _) {
    if (_prefs.paged && _controller.isReady && _controller.currentZoom <= 1.01) _realign(_page);
  }

  bool _onTap(BuildContext ctx, PdfViewerController c, PdfViewerGeneralTapHandlerDetails d) {
    if (d.type != PdfViewerGeneralTapType.tap) return false;
    final x = d.localPosition.dx;
    if (_prefs.paged && !_zoomed && !_searching && x < _view.width * 0.3) {
      _turn(-1);
    } else if (_prefs.paged && !_zoomed && !_searching && x > _view.width * 0.7) {
      _turn(1);
    } else if (!_searching) {
      _toggleControls();
    }
    return false;
  }

  bool? _onKey(PdfViewerKeyHandlerParams params, LogicalKeyboardKey key, bool isRealKeyPress) {
    if (!_prefs.paged) return null;
    if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.pageUp) {
      _turn(-1);
    } else if (key == LogicalKeyboardKey.arrowRight || key == LogicalKeyboardKey.pageDown) {
      _turn(1);
    } else {
      return null;
    }
    return true;
  }

  void _setPrefs(PdfReaderPrefs prefs) {
    final page = _page;
    final relayout = prefs.paged != _prefs.paged || prefs.fitWidth != _prefs.fitWidth || prefs.spread != _prefs.spread;
    setState(() {
      _prefs = prefs;
      if (relayout) _zoomed = false;
    });
    ScopedPrefs.setString(_prefsKey, prefs.encode());
    if (!relayout) return;
    Future.delayed(const Duration(milliseconds: 60), () async {
      if (!mounted || !_controller.isReady) return;
      await _controller.setZoom(_controller.centerPosition, 1, duration: Duration.zero);
      if (mounted) await _goTo(page, animate: false);
    });
  }

  // ── Password ──

  Future<String?> _providePassword() => _password.next(_askPassword);

  Future<String?> _askPassword(bool wrong) async {
    if (!mounted) return null;
    var typed = '';
    final l = AppLocalizations.of(context)!;
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: Text(l.pdfxPasswordTitle),
        content: TextField(
          autofocus: true,
          obscureText: true,
          enableSuggestions: false,
          autocorrect: false,
          decoration: InputDecoration(
            labelText: l.pdfxPasswordLabel,
            helperText: wrong ? null : l.pdfxPasswordPrompt,
            helperMaxLines: 2,
            errorText: wrong ? l.pdfxPasswordWrong : null,
            errorMaxLines: 2,
          ),
          onChanged: (v) => typed = v,
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel)),
          TextButton(onPressed: () => Navigator.pop(ctx, typed), child: Text(MaterialLocalizations.of(ctx).okButtonLabel)),
        ],
      ),
    );
  }

  Widget _loadError(BuildContext context, Object error, StackTrace? stack, PdfDocumentRef ref) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final locked = error is PdfPasswordException;
    if (!locked) debugPrint('[Pdf] load failed: $error');
    return Container(
      color: cs.surface,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(locked ? Icons.lock_outline_rounded : Icons.error_outline_rounded, size: 40, color: cs.onSurfaceVariant),
        const SizedBox(height: 12),
        Text(locked ? l.pdfxPasswordRequired : l.pdfxOpenFailed,
            textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () {
            _password.reset();
            ref.resolveListenable().load(forceReload: true);
          },
          child: Text(l.pdfxRetry),
        ),
        TextButton(
          onPressed: () => Navigator.pop(this.context),
          child: Text(MaterialLocalizations.of(context).backButtonTooltip),
        ),
      ]),
    );
  }

  Future<void> _onReady(PdfDocument document, PdfViewerController controller) async {
    _password.reset();
    _pageCount = controller.pageCount;
    _searcher?.dispose();
    _searcher = PdfTextSearcher(controller)..addListener(_onSearchChanged);
    _realign(_initialPage.clamp(1, _pageCount > 0 ? _pageCount : 1));
    try {
      final o = await document.loadOutline();
      if (mounted) setState(() => _outline = o);
    } catch (e) {
      debugPrint('[Pdf] outline not read: $e');
    }
    if (mounted) setState(() {});
  }

  // ── Search ──

  final FocusNode _searchFocus = FocusNode();

  void _openSearch() {
    if (_searcher == null) return;
    setState(() => _searching = true);
    // The reader already holds the focus for its keys, so autofocus on the
    // field would do nothing.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _searching) _searchFocus.requestFocus();
    });
  }

  void _closeSearch() {
    _searcher?.resetTextSearch();
    _query.clear();
    _jumpToFirstMatch = false;
    setState(() => _searching = false);
  }

  void _search(String text) {
    final s = _searcher;
    if (s == null) return;
    final q = text.trim();
    if (q.isEmpty) {
      _jumpToFirstMatch = false;
      s.resetTextSearch();
    } else if (q != s.pattern) {
      // Drops the previous results at once, so they are never stepped through.
      s.resetTextSearch();
      _jumpToFirstMatch = true;
      s.startTextSearch(q, goToFirstMatch: false);
    }
    setState(() {});
  }

  void _onSearchChanged() {
    if (!mounted) return;
    final s = _searcher!;
    if (_jumpToFirstMatch && s.matches.isNotEmpty) {
      final at = pdfFirstMatchFrom([for (final m in s.matches) m.pageNumber], _page)!;
      // Wait for the rest when nothing from this page on has turned up yet.
      if (s.matches[at].pageNumber >= _page || !s.isSearching) {
        _jumpToFirstMatch = false;
        unawaited(_showMatch(at));
      }
    }
    setState(() {});
  }

  Future<void> _showMatch(int index) async {
    final s = _searcher;
    if (s == null || index < 0 || index >= s.matches.length) return;
    final match = s.matches[index];
    await s.goToMatchOfIndex(index);
    if (!mounted || !_controller.isReady) return;
    final rect = _controller.calcRectForRectInsidePage(pageNumber: match.pageNumber, rect: match.bounds);
    await _goTo(match.pageNumber, focus: rect);
  }

  void _stepMatch(int delta) {
    final s = _searcher;
    if (s == null) return;
    final to = pdfStepMatch(s.currentIndex, delta, s.matches.length);
    if (to != null) {
      _jumpToFirstMatch = false;
      unawaited(_showMatch(to));
    }
  }

  Widget _searchBar(AppLocalizations l, ColorScheme cs) {
    final s = _searcher;
    final count = s?.matches.length ?? 0;
    final at = s?.currentIndex;
    final busy = s?.isSearching ?? false;
    final done = !busy && s?.pattern != null && s!.pattern == _query.text.trim();
    final status = count > 0 ? '${at == null ? 0 : at + 1}/$count' : (done ? l.pdfxNoResults : '');
    return Material(
      color: cs.surface,
      elevation: PlayerSettings.einkMode ? 0 : 3,
      child: SafeArea(
        bottom: false,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            IconButton(
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              icon: const Icon(Icons.close_rounded),
              onPressed: _closeSearch,
            ),
            Expanded(
              child: TextField(
                controller: _query,
                focusNode: _searchFocus,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(hintText: l.pdfxSearchHint, border: InputBorder.none, isDense: true),
                onChanged: _search,
                onSubmitted: (v) => count > 0 && s?.pattern == v.trim() ? _stepMatch(1) : _search(v),
              ),
            ),
            if (status.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(status, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ),
            IconButton(
              tooltip: l.pdfxPrevResult,
              icon: const Icon(Icons.keyboard_arrow_up_rounded),
              onPressed: count > 0 ? () => _stepMatch(-1) : null,
            ),
            IconButton(
              tooltip: l.pdfxNextResult,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              onPressed: count > 0 ? () => _stepMatch(1) : null,
            ),
          ]),
          SizedBox(height: 2, child: busy ? LinearProgressIndicator(value: s?.searchProgress) : null),
        ]),
      ),
    );
  }

  // ── Bookmarks ──

  ApiService? get _syncApi => _otherAccount || (_lib?.isOffline ?? true) ? null : _api;

  int? _pageOf(EbookAnnotation b) => pdfBookmarkPage(_fileId, b.cfi);

  /// The bookmarks on any page now showing as one row.
  List<EbookAnnotation> get _bookmarksHere {
    final last = _lastOfRow(_page);
    return _bookmarks.where((b) {
      final p = _pageOf(b);
      return p != null && p >= _page && p <= last;
    }).toList();
  }

  Future<List<EbookAnnotation>> _localBookmarks() async =>
      (await _annotations.getBookmarks(widget.itemId)).where((b) => _pageOf(b) != null).toList();

  Future<void> _loadBookmarks() async {
    try {
      var local = await _localBookmarks();
      if (mounted) setState(() => _bookmarks = local);
      final api = _syncApi;
      if (api == null) return;
      final server = await api.pdfBookmarks(widget.itemId, _fileId);
      if (server == null || !mounted) return;
      final plan = pdfBookmarkPlan(
        [for (final b in local) (id: b.id, serverId: b.serverId, page: _pageOf(b)!)],
        [for (final s in server) (serverId: s['id'] as String, page: s['page'] as int)],
      );
      for (final id in plan.drop) {
        await _annotations.delete(itemId: widget.itemId, annotationId: id);
      }
      for (final b in plan.push) {
        if (!mounted) return;
        final sid = await api.addPdfBookmark(widget.itemId, _fileId,
            page: b.page, title: AppLocalizations.of(context)!.pdfxPage(b.page));
        if (sid != null) {
          await _annotations.setServerId(itemId: widget.itemId, annotationId: b.id, serverId: sid);
        }
      }
      for (final s in plan.add) {
        await _annotations.addBookmark(
            itemId: widget.itemId, cfi: pdfBookmarkKey(_fileId, s.page), serverId: s.serverId);
      }
      local = await _localBookmarks();
      if (mounted) setState(() => _bookmarks = local);
    } catch (e) {
      debugPrint('[Pdf] bookmarks not loaded: $e');
    }
  }

  /// Removes [b] from the server first when it is there: one only removed
  /// here would come back with the next sync.
  Future<bool> _removeBookmark(EbookAnnotation b) async {
    final sid = b.serverId;
    if (sid != null && !_otherAccount) {
      final api = _api;
      if (api == null || !await api.deleteEbookBookmark(widget.itemId, sid)) {
        if (mounted) {
          showOverlayToast(context, AppLocalizations.of(context)!.pdfxBookmarkRemoveFailed,
              icon: Icons.cloud_off_rounded);
        }
        return false;
      }
    }
    await _annotations.delete(itemId: widget.itemId, annotationId: b.id);
    _bookmarks.removeWhere((x) => x.id == b.id);
    return true;
  }

  bool _toggling = false;

  Future<void> _toggleBookmark() async {
    if (_toggling) return;
    _toggling = true;
    try {
      final l = AppLocalizations.of(context)!;
      final page = _page;
      final here = _bookmarksHere;
      if (here.isNotEmpty) {
        for (final b in here) {
          await _removeBookmark(b);
        }
      } else {
        final sid = await _syncApi?.addPdfBookmark(widget.itemId, _fileId, page: page, title: l.pdfxPage(page));
        final added = await _annotations.addBookmark(
            itemId: widget.itemId, cfi: pdfBookmarkKey(_fileId, page), serverId: sid);
        _bookmarks.insert(0, added);
        if (mounted) showOverlayToast(context, l.bookmarkAdded, icon: Icons.bookmark_rounded);
      }
      if (mounted) setState(() {});
    } finally {
      _toggling = false;
    }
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
        final marks = [..._bookmarks]..sort((a, b) => _pageOf(a)!.compareTo(_pageOf(b)!));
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
                  child: ListView(shrinkWrap: true, children: [
                    for (final b in marks)
                      Dismissible(
                        key: ValueKey(b.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 16),
                          color: cs.error,
                          child: Icon(Icons.delete_rounded, color: cs.onError),
                        ),
                        confirmDismiss: (_) => _removeBookmark(b),
                        onDismissed: (_) {
                          setSheet(() {});
                          if (mounted) setState(() {});
                        },
                        child: ListTile(
                          dense: true,
                          leading: Icon(Icons.bookmark_rounded, color: cs.primary),
                          title: Text(l.pdfxPage(_pageOf(b)!)),
                          onTap: () {
                            Navigator.pop(ctx);
                            _goTo(_pageOf(b)!);
                          },
                        ),
                      ),
                  ]),
                ),
            ]),
          ),
        );
      }),
    );
  }

  // ── Go to page and view settings ──

  Future<void> _askPage() async {
    final count = _pageCount;
    if (count <= 0) return;
    final l = AppLocalizations.of(context)!;
    var typed = '';
    var invalid = false;
    final page = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setDialog) {
        void submit() {
          final n = pdfParsePage(typed, count);
          if (n == null) {
            setDialog(() => invalid = true);
          } else {
            Navigator.pop(ctx, n);
          }
        }

        return AlertDialog(
          scrollable: true,
          title: Text(l.pdfxGoToPage),
          content: TextField(
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l.pdfxPageRange(count),
              errorText: invalid ? l.pdfxInvalidPage : null,
            ),
            onChanged: (v) => typed = v,
            onSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel)),
            TextButton(onPressed: submit, child: Text(MaterialLocalizations.of(ctx).okButtonLabel)),
          ],
        );
      }),
    );
    if (page != null && mounted) await _goTo(page);
  }

  void _showViewSettings() {
    final l = AppLocalizations.of(context)!;
    showAppSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(builder: (ctx, setSheet) {
        void change(PdfReaderPrefs p) {
          if (!mounted) return;
          _setPrefs(p);
          setSheet(() {});
        }

        Widget choice<T>(String title, T value, Map<T, String> options, ValueChanged<T> onPick) => Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(title, style: Theme.of(ctx).textTheme.titleSmall),
                const SizedBox(height: 8),
                SegmentedButton<T>(
                  showSelectedIcon: false,
                  segments: [for (final o in options.entries) ButtonSegment(value: o.key, label: Text(o.value))],
                  selected: {value},
                  onSelectionChanged: (s) => onPick(s.first),
                ),
              ]),
            );

        return SafeArea(
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              choice<bool>(l.pdfxScrolling, _prefs.paged, {false: l.pdfxContinuous, true: l.pdfxPaged},
                  (v) => change(_prefs.copyWith(paged: v))),
              choice<bool>(l.pdfxFit, _prefs.fitWidth, {true: l.pdfxFitWidth, false: l.pdfxFitPage},
                  (v) => change(_prefs.copyWith(fitWidth: v))),
              choice<PdfTint>(
                  l.pdfxColors,
                  _prefs.tint,
                  {PdfTint.normal: l.pdfxNormal, PdfTint.night: l.pdfxNight, PdfTint.sepia: l.pdfxSepia},
                  (v) => change(_prefs.copyWith(tint: v))),
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                title: Text(l.pdfxSpread),
                value: _prefs.spread,
                onChanged: (v) => change(_prefs.copyWith(spread: v)),
              ),
            ]),
          ),
        );
      }),
    );
  }

  Widget _viewer(ColorScheme cs) => LayoutBuilder(builder: (context, constraints) {
        final size = constraints.biggest;
        if (size != _view) {
          // Turning the phone keeps the page being read.
          if (_view != Size.zero) _realign(_page);
          _view = size;
        }
        return Listener(
          onPointerDown: _onPointerDown,
          onPointerUp: _onPointerEnd,
          onPointerCancel: _onPointerEnd,
          // Always present, so changing colors never rebuilds the viewer.
          child: ColorFiltered(
            // Not over the load error, which follows the app's own colors.
            colorFilter: ColorFilter.matrix(pdfTintMatrix(_pageCount > 0 ? _prefs.tint : PdfTint.normal)),
            child: PdfViewer.file(
              _file!.path,
              controller: _controller,
              initialPageNumber: _initialPage,
              passwordProvider: _providePassword,
              params: PdfViewerParams(
                // Off-white under a filter, so pages still stand out from it.
                backgroundColor: _prefs.tint == PdfTint.normal ? cs.surface : const Color(0xFFDDDDDD),
                layoutPages: _layout,
                calculateCurrentPageNumber: (visible, rects, _) =>
                    pdfCurrentPage(visible, rects, _rows, paged: _prefs.paged),
                sizeDelegateProvider: PdfViewerSizeDelegateProviderLegacy(
                  minScale: _prefs.paged ? 1 : 0.5,
                  maxScale: 8,
                  useAlternativeFitScaleAsMinScale: false,
                  calculateInitialZoom: _unitZoom,
                ),
                panAxis: _prefs.paged && !_zoomed ? PanAxis.vertical : PanAxis.free,
                onViewerReady: _onReady,
                onPageChanged: _onPageChanged,
                onInteractionEnd: _onInteractionEnd,
                onGeneralTap: _onTap,
                onKey: _onKey,
                errorBannerBuilder: _loadError,
                pagePaintCallbacks: [
                  if (_searcher != null) _searcher!.pageTextMatchPaintCallback,
                ],
              ),
            ),
          ),
        );
      });

  void _showOutline() {
    final cs = Theme.of(context).colorScheme;
    Widget header(BuildContext ctx, {required bool showClose}) => Padding(
      padding: showClose
          ? const EdgeInsets.fromLTRB(16, 8, 8, 8)
          : const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              AppLocalizations.of(ctx)!.readerChapters,
              style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
            ),
          ),
          if (showClose)
            IconButton(
              tooltip: MaterialLocalizations.of(ctx).closeButtonTooltip,
              onPressed: () => Navigator.pop(ctx),
              icon: const Icon(Icons.close_rounded),
            ),
        ],
      ),
    );

    final opening = OpenAtRow();
    showAdaptiveActionMenu<void>(
      context: context,
      backgroundColor: cs.surface,
      desktopWidth: 520,
      desktopScrollWrap: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        opening.place();
        if (!ModalSurface.isDesktopOf(ctx)) {
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                header(ctx, showClose: false),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: _outlineTiles(ctx, opening.anchor),
                  ),
                ),
              ],
            ),
          );
        }
        return AdaptiveDraggableScrollableSheet(
          expand: false,
          builder: (_, scrollController) => SafeArea(
            child: Column(
              children: [
                header(ctx, showClose: true),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: _outlineTiles(ctx, opening.anchor),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _outlineTiles(BuildContext ctx, GlobalKey anchor) {
    final cs = Theme.of(ctx).colorScheme;
    final rows = <({PdfOutlineNode node, int depth})>[];
    void walk(List<PdfOutlineNode> nodes, int depth) {
      for (final n in nodes) {
        if (n.title.trim().isNotEmpty) rows.add((node: n, depth: depth));
        walk(n.children, depth + 1);
      }
    }

    walk(_outline, 0);
    // The current chapter is the last one that starts on or before this page.
    var current = -1;
    final shown = _lastOfRow(_page);
    for (var i = 0; i < rows.length; i++) {
      final page = rows[i].node.dest?.pageNumber;
      if (page != null && page <= shown) current = i;
    }
    final anchorAt = OpenAtRow.rowAbove(current);
    return [
      for (var i = 0; i < rows.length; i++)
        ListTile(
          key: i == anchorAt ? anchor : null,
          dense: true,
          selected: i == current,
          selectedTileColor: cs.primary.withValues(alpha: Tints.soft),
          contentPadding: EdgeInsets.only(left: 16.0 + rows[i].depth * 16, right: 16),
          title: Text(rows[i].node.title.trim(), maxLines: 2, overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: cs.onSurface,
                  fontWeight: i == current ? FontWeight.w600 : null)),
          onTap: () {
            Navigator.pop(ctx);
            final dest = rows[i].node.dest;
            if (dest == null) return;
            // A spot within a page has no place in the paged slots.
            _prefs.paged ? _goTo(dest.pageNumber) : _controller.goToDest(dest);
          },
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = AppLocalizations.of(context)!;

    Widget body;
    if (_loading) {
      body = const Center(child: AdaptiveSpinner());
    } else if (_error != null || _file == null) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(_error ?? l.noEbookFileFound,
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant)),
        ),
      );
    } else {
      final pct = _pageCount > 0 ? ((_page / _pageCount) * 100).round() : 0;
      body = Stack(
        children: [
          Positioned.fill(child: _viewer(cs)),

          if (_searching)
            Positioned(top: 0, left: 0, right: 0, child: _searchBar(l, cs)),

          if (!AppPlatform.isTv && !_searching) ...[
            Positioned(
              top: 0, left: 0, right: 0,
              child: ReaderTopBar(
                shown: _showControls,
                bg: cs.surface,
                fg: cs.onSurface,
                accent: cs.primary,
                title: widget.title,
                onClose: () => Navigator.pop(context),
                progress: _pageCount > 0 ? _page / _pageCount : 0,
                place: '$_page / ${_pageCount > 0 ? _pageCount : '-'}',
                percent: '$pct%',
                actions: [
                  ReaderDisplayButton(color: cs.onSurface),
                  ReaderTopBar.button(
                    icon: _bookmarksHere.isNotEmpty ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    tooltip: l.addBookmark,
                    onPressed: _toggleBookmark,
                    color: _bookmarksHere.isNotEmpty ? cs.primary : cs.onSurface,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0, right: 0, bottom: 0,
              child: ReaderControls(
                shown: _showControls,
                bg: cs.surface,
                fg: cs.onSurface,
                onHide: () => setState(() => _showControls = false),
                tools: [
                  for (final t in [
                    if (_outline.isNotEmpty) (Icons.list_rounded, l.readerChapters, _showOutline),
                    (Icons.search_rounded, l.pdfxSearch, _openSearch),
                    (Icons.bookmarks_outlined, l.bookmarks, _showBookmarks),
                    (Icons.pin_outlined, l.pdfxGoToPage, _askPage),
                    (Icons.tune_rounded, l.pdfxView, _showViewSettings),
                  ])
                    ReaderPanelTool(icon: t.$1, label: t.$2, onTap: t.$3, fg: cs.onSurface, accent: cs.primary),
                ],
              ),
            ),
          ],

          // On a TV the controls stay bars along the edges for the remote.
          if (AppPlatform.isTv && !_searching)
          Positioned(
            top: 0, left: 0, right: 0,
            child: ReaderEdgeBar(
              top: true,
              shown: _showControls,
              bg: cs.surface,
              fg: cs.onSurface,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Row(children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_rounded, color: cs.onSurface),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(widget.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: tt.titleSmall?.copyWith(color: cs.onSurface)),
                ),
                for (final t in [
                  if (_outline.isNotEmpty) (Icons.list_rounded, l.readerChapters, _showOutline),
                  (Icons.search_rounded, l.pdfxSearch, _openSearch),
                  (
                    _bookmarksHere.isNotEmpty ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    l.addBookmark,
                    _toggleBookmark,
                  ),
                  (Icons.bookmarks_outlined, l.bookmarks, _showBookmarks),
                  (Icons.pin_outlined, l.pdfxGoToPage, _askPage),
                  (Icons.tune_rounded, l.pdfxView, _showViewSettings),
                ])
                  IconButton(tooltip: t.$2, icon: Icon(t.$1, color: cs.onSurface), onPressed: t.$3),
              ]),
            ),
          ),

          if (AppPlatform.isTv)
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: ReaderEdgeBar(
              top: false,
              shown: _showControls,
              bg: cs.surface,
              fg: cs.onSurface,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(children: [
                Text('$_page / ${_pageCount > 0 ? _pageCount : '-'}',
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                const Spacer(),
                Text('$pct%', style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
          ),
        ],
      );
    }

    // Back and Esc close the search before they close the book.
    final page = PopScope(
      canPop: !_searching,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _searching) _closeSearch();
      },
      // The search keyboard must not resize the viewer: that realigns the page
      // and loses the match, or turns a portrait phone into a double spread.
      child: Scaffold(backgroundColor: cs.surface, resizeToAvoidBottomInset: false, body: body),
    );
    return AppPlatform.isTv ? page : ReaderEscapeCloses(child: page);
  }
}
