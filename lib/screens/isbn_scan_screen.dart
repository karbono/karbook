import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../services/barcode_decoder.dart';
import '../utils/app_platform.dart';
import '../utils/haptics.dart';
import '../utils/isbn.dart';
import '../widgets/absorb_page_header.dart';

/// What the scanner found: a book in the library, or an ISBN to ask for.
typedef IsbnScanResult = ({String? bookId, String? requestIsbn});

/// Reads a book's barcode with the camera, or takes its ISBN typed in, and
/// looks for it in the library.
class IsbnScanScreen extends StatefulWidget {
  const IsbnScanScreen({super.key});

  static Future<IsbnScanResult?> open(BuildContext context) => Navigator.push<IsbnScanResult>(
        context,
        MaterialPageRoute(builder: (_) => const IsbnScanScreen()),
      );

  @override
  State<IsbnScanScreen> createState() => _IsbnScanScreenState();
}

enum _Camera { starting, running, denied, none }

class _IsbnScanScreenState extends State<IsbnScanScreen> with WidgetsBindingObserver {
  final _text = TextEditingController();
  CameraController? _controller;
  _Camera _camera = _Camera.starting;
  bool _decoding = false;
  bool _looking = false;
  DateTime _lastFrame = DateTime(0);

  /// The last ISBN looked up without a result, so the camera still pointing
  /// at it doesn't ask again.
  String? _missed;
  String? _message;
  int _session = 0;

  /// Only phones have a camera plugin that hands over frames.
  static bool get _hasCamera => AppPlatform.isAndroid || AppPlatform.isIOS;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_hasCamera) {
      _startCamera();
    } else {
      _camera = _Camera.none;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopCamera();
    _text.dispose();
    super.dispose();
  }

  // Not on inactive: the permission question itself makes the app inactive.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_hasCamera) return;
    if (state == AppLifecycleState.paused) {
      _stopCamera();
    } else if (state == AppLifecycleState.resumed && _controller == null) {
      _startCamera();
    }
  }

  void _stopCamera() {
    _session++;
    final c = _controller;
    _controller = null;
    // Disposing also ends the frame stream.
    c?.dispose();
  }

  Future<void> _startCamera() async {
    final session = ++_session;
    if (mounted) setState(() => _camera = _Camera.starting);
    CameraController? c;
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) throw CameraException('none', 'No camera');
      final back = cameras.firstWhere((x) => x.lensDirection == CameraLensDirection.back,
          orElse: () => cameras.first);
      if (!mounted || session != _session) return;
      c = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: AppPlatform.isIOS ? ImageFormatGroup.bgra8888 : ImageFormatGroup.yuv420,
      );
      _controller = c;
      await c.initialize();
      if (!mounted || session != _session) {
        await c.dispose();
        return;
      }
      await c.startImageStream(_onFrame);
      if (mounted && session == _session) setState(() => _camera = _Camera.running);
    } catch (e) {
      debugPrint('[ISBN] camera: $e');
      await c?.dispose();
      if (!mounted || session != _session) return;
      _controller = null;
      final denied = e is CameraException && e.code.startsWith('CameraAccess');
      setState(() => _camera = denied ? _Camera.denied : _Camera.none);
    }
  }

  Future<void> _onFrame(CameraImage image) async {
    if (_decoding || _looking || !mounted) return;
    final now = DateTime.now();
    if (now.difference(_lastFrame) < const Duration(milliseconds: 250)) return;
    _lastFrame = now;
    _decoding = true;
    try {
      final plane = image.planes.first;
      final gray = cropGray(
        plane.bytes,
        width: image.width,
        height: image.height,
        rowStride: plane.bytesPerRow,
        pixelStride: image.format.group == ImageFormatGroup.bgra8888 ? 4 : 1,
      );
      if (gray == null) return;
      final isbn = await compute(decodeIsbn, gray);
      if (isbn == null || isbn == _missed || !mounted || _looking) return;
      Haptics.medium();
      _text.text = isbn;
      await _lookUp(isbn);
    } finally {
      _decoding = false;
    }
  }

  void _submit() {
    final l = AppLocalizations.of(context)!;
    final isbn = normalizeIsbn(_text.text);
    if (isbn == null) {
      setState(() => _message = l.libxIsbnInvalid);
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    _lookUp(isbn);
  }

  Future<void> _lookUp(String isbn) async {
    final api = context.read<AuthProvider>().apiService;
    final l = AppLocalizations.of(context)!;
    if (api == null || _looking) return;
    setState(() {
      _looking = true;
      _message = null;
    });
    try {
      final bookId = await api.findBookByIsbn(isbnForms(isbn));
      final canRequest = bookId == null && (await api.bookRequestAccess()).canRequest;
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      if (bookId != null || canRequest) {
        Navigator.pop<IsbnScanResult>(context, (bookId: bookId, requestIsbn: canRequest ? isbn : null));
        return;
      }
      _missed = isbn;
      setState(() => _message = l.libxIsbnNotFound(isbn));
    } catch (e) {
      debugPrint('[ISBN] lookup: $e');
      _missed = isbn;
      if (mounted) setState(() => _message = l.libxIsbnLookupFailed);
    } finally {
      if (mounted) setState(() => _looking = false);
    }
  }

  Widget _viewfinder(AppLocalizations l, ColorScheme cs, TextTheme tt) {
    final c = _controller;
    if (_camera == _Camera.running && c != null && c.value.isInitialized) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(alignment: Alignment.center, children: [
          Center(child: CameraPreview(c)),
          FractionallySizedBox(
            widthFactor: 0.8,
            child: Container(height: 2, color: cs.primary),
          ),
        ]),
      );
    }
    if (_camera == _Camera.starting) return const Center(child: CircularProgressIndicator());
    final denied = _camera == _Camera.denied;
    return Center(
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.no_photography_rounded, size: 40, color: cs.onSurfaceVariant),
          const SizedBox(height: 8),
          Text(denied ? l.libxCameraDenied : l.libxCameraUnavailable,
              textAlign: TextAlign.center, style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          if (denied) TextButton(onPressed: openAppSettings, child: Text(l.libxCameraSettings)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final entry = Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        controller: _text,
        autofocus: !_hasCamera,
        keyboardType: TextInputType.text,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          labelText: l.libxIsbnLabel,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      const SizedBox(height: 10),
      FilledButton.icon(
        onPressed: _looking ? null : _submit,
        icon: _looking
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.search_rounded, size: 18),
        label: Text(l.libxIsbnSearch),
      ),
      if (_message != null) ...[
        const SizedBox(height: 10),
        Text(_message!, textAlign: TextAlign.center, style: tt.bodyMedium?.copyWith(color: cs.error)),
      ],
    ]);

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
            child: Row(children: [
              Expanded(child: AbsorbPageHeader(title: l.libxScanTitle, padding: EdgeInsets.zero)),
              IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                icon: Icon(Icons.close_rounded, color: cs.onSurfaceVariant),
                onPressed: () => Navigator.pop(context),
              ),
            ]),
          ),
          Expanded(
            child: LayoutBuilder(builder: (context, box) {
              if (!_hasCamera) {
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: entry),
                  ),
                );
              }
              // Side by side on a phone on its side and wide tablets.
              final wide = box.maxWidth > box.maxHeight;
              final finder = Padding(padding: const EdgeInsets.all(16), child: _viewfinder(l, cs, tt));
              final form = SingleChildScrollView(padding: const EdgeInsets.all(16), child: entry);
              return wide
                  ? Row(children: [Expanded(child: finder), SizedBox(width: 320, child: form)])
                  : Column(children: [
                      Expanded(child: finder),
                      ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: box.maxHeight * 0.55),
                        child: form,
                      ),
                    ]);
            }),
          ),
        ]),
      ),
    );
  }
}
