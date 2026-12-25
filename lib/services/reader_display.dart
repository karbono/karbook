import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_platform.dart';

/// How a reader is turned: with the phone, or held one way.
enum ReaderOrientation { auto, portrait, landscape }

/// The saved orientation, or null for none saved (or one not understood).
ReaderOrientation? parseReaderOrientation(Object? raw) {
  for (final o in ReaderOrientation.values) {
    if (o.name == raw) return o;
  }
  return null;
}

/// A saved or dragged brightness made safe: null leaves the system's. Never
/// all the way down, which would black out the screen and the way back.
double? readerBrightness(Object? raw) {
  if (raw is! num) return null;
  final v = raw.toDouble();
  if (v.isNaN || v < 0) return null;
  return v.clamp(minReaderBrightness, 1.0).toDouble();
}

const minReaderBrightness = 0.05;

List<DeviceOrientation> readerOrientations(ReaderOrientation o) => switch (o) {
      ReaderOrientation.portrait => const [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
      ReaderOrientation.landscape => const [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight],
      ReaderOrientation.auto => DeviceOrientation.values,
    };

/// Orientation and screen brightness while a reader is open. Both are the
/// reader's own: closing the last one gives back the app's.
class ReaderDisplay with ChangeNotifier {
  ReaderDisplay._();
  static final ReaderDisplay instance = ReaderDisplay._();

  static const _channel = MethodChannel('com.absorb.reader_brightness');
  static const _kOrientation = 'reader_orientation';
  static const _kBrightness = 'reader_brightness';

  static bool get canRotate => !AppPlatform.lacksPhonePlugins && !AppPlatform.isTv;
  static bool get canDim => (AppPlatform.isAndroid || AppPlatform.isIOS) && !AppPlatform.isTv;
  static bool get supported => canRotate || canDim;

  int _open = 0;
  ReaderOrientation? _orientation;
  double? _brightness;

  /// Null while the reader follows the app's rotation setting.
  ReaderOrientation? get orientation => _orientation;

  /// Null while the screen follows the system.
  double? get brightness => _brightness;

  /// What the app's own rotation lock must give way to right now.
  List<DeviceOrientation>? get orientationOverride {
    final o = _orientation;
    return _open > 0 && o != null ? readerOrientations(o) : null;
  }

  Future<void> opened() async {
    _open++;
    if (!supported) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      _orientation = parseReaderOrientation(prefs.get(_kOrientation));
      _brightness = readerBrightness(prefs.get(_kBrightness));
    } catch (e) {
      debugPrint('[ReaderDisplay] could not read the settings: $e');
    }
    // Closed again while the settings were being read.
    if (_open == 0) return;
    await _applyOrientation();
    if (_brightness != null) await _applyBrightness(_brightness);
    notifyListeners();
  }

  /// True when that was the last reader, and the app's rotation is due back.
  bool closed() {
    if (_open > 0) _open--;
    if (_open > 0) return false;
    if (canDim) _applyBrightness(null);
    return true;
  }

  Future<void> setOrientation(ReaderOrientation o) async {
    _orientation = o;
    notifyListeners();
    await _applyOrientation();
    await (await SharedPreferences.getInstance()).setString(_kOrientation, o.name);
  }

  /// [save] false while a slider is still being dragged.
  Future<void> setBrightness(double? value, {bool save = true}) async {
    _brightness = value == null ? null : readerBrightness(value);
    notifyListeners();
    await _applyBrightness(_brightness);
    if (!save) return;
    final prefs = await SharedPreferences.getInstance();
    final v = _brightness;
    v == null ? await prefs.remove(_kBrightness) : await prefs.setDouble(_kBrightness, v);
  }

  /// The screen's brightness as it is, to start the slider from.
  Future<double?> currentBrightness() async {
    try {
      return readerBrightness(await _channel.invokeMethod<num>('get'));
    } catch (e) {
      debugPrint('[ReaderDisplay] brightness unknown: $e');
      return null;
    }
  }

  /// iOS brightness is the whole phone's, so it is given back while the app is
  /// away and taken again on return.
  void appHidden() {
    if (canDim && _brightness != null) _applyBrightness(null);
  }

  void appResumed() {
    if (canDim && _open > 0 && _brightness != null) _applyBrightness(_brightness);
  }

  Future<void> _applyOrientation() async {
    final override = orientationOverride;
    if (!canRotate || override == null) return;
    await SystemChrome.setPreferredOrientations(override);
  }

  Future<void> _applyBrightness(double? value) async {
    if (!canDim) return;
    try {
      await _channel.invokeMethod('set', {'value': value});
    } catch (e) {
      debugPrint('[ReaderDisplay] brightness($value) failed: $e');
    }
  }
}
