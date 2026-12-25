import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../utils/app_platform.dart';

/// One sentence of the book: where it is and what it says.
typedef TtsSentence = ({String cfi, String text});

/// The sentences of one section of the book, [at] being the one the asked
/// place falls in, out of [count] sections.
typedef TtsSection = ({int section, int count, int at, List<TtsSentence> sentences});

/// A voice of the device's speech engine.
typedef TtsVoice = ({String name, String locale});

const ttsDefaultLanguage = 'es-ES';
const ttsSpeeds = [0.5, 0.75, 1.0, 1.15, 1.3, 1.5, 1.75, 2.0];

const _languageNames = {
  'spa': 'es', 'spanish': 'es', 'español': 'es', 'espanol': 'es', 'castellano': 'es',
  'eng': 'en', 'english': 'en', 'fre': 'fr', 'fra': 'fr', 'french': 'fr',
  'ger': 'de', 'deu': 'de', 'german': 'de', 'ita': 'it', 'italian': 'it',
  'por': 'pt', 'portuguese': 'pt', 'cat': 'ca', 'catalan': 'ca', 'glg': 'gl',
  'baq': 'eu', 'eus': 'eu', 'jpn': 'ja', 'japanese': 'ja', 'chi': 'zh', 'zho': 'zh',
  'rus': 'ru', 'dut': 'nl', 'nld': 'nl',
};

const _regions = {
  'es': 'ES', 'en': 'US', 'fr': 'FR', 'de': 'DE', 'it': 'IT', 'pt': 'PT', 'ca': 'ES',
  'gl': 'ES', 'eu': 'ES', 'ja': 'JP', 'zh': 'CN', 'ru': 'RU', 'nl': 'NL',
};

/// The speech locale for what a book says its language is, which can be a
/// code, a name, or nothing. Spanish when it says nothing usable.
String ttsLanguageFor(String? book) {
  final parts = (book ?? '').trim().replaceAll('_', '-').split('-');
  var code = parts.first.toLowerCase();
  code = _languageNames[code] ?? code;
  // "und" and "mul" are the codes for not knowing.
  if (!RegExp(r'^[a-z]{2,3}$').hasMatch(code) || const ['und', 'mul', 'zxx', 'mis'].contains(code)) {
    return ttsDefaultLanguage;
  }
  final region = parts.length > 1 && RegExp(r'^([A-Za-z]{2}|\d{3})$').hasMatch(parts.last)
      ? parts.last.toUpperCase()
      : _regions[code];
  return region == null ? code : '$code-$region';
}

/// [speed] (1 is normal) in the engine's own numbers: Android, iOS and macOS
/// call normal 0.5.
double ttsEngineRate(double speed, {required bool halfScale}) {
  final s = speed.isFinite ? speed.clamp(ttsSpeeds.first, ttsSpeeds.last).toDouble() : 1.0;
  return halfScale ? (s * 0.5).clamp(0.0, 1.0).toDouble() : s;
}

/// [text] in pieces the engine takes in one go, cut between words where it
/// can be. Text with nothing to say gives no pieces.
List<String> splitForSpeech(String text, {int max = 3500}) {
  var rest = text.trim();
  if (!RegExp(r'[\p{L}\p{N}]', unicode: true).hasMatch(rest)) return const [];
  final out = <String>[];
  while (rest.length > max) {
    var cut = rest.lastIndexOf(' ', max);
    if (cut <= 0) cut = max;
    out.add(rest.substring(0, cut).trim());
    rest = rest.substring(cut).trim();
  }
  if (rest.isNotEmpty) out.add(rest);
  return out;
}

/// The engine's voice list, which is whatever the platform hands over.
List<TtsVoice> parseTtsVoices(Object? raw) {
  if (raw is! List) return const [];
  final out = <TtsVoice>{};
  for (final v in raw) {
    if (v is! Map) continue;
    final name = v['name'], locale = v['locale'];
    if (name is String && name.isNotEmpty && locale is String && locale.isNotEmpty) {
      out.add((name: name, locale: locale));
    }
  }
  return out.toList()..sort((a, b) => '${a.locale} ${a.name}'.compareTo('${b.locale} ${b.name}'));
}

/// The voices that speak [language], those of its own region first.
List<TtsVoice> voicesFor(List<TtsVoice> all, String language) {
  String norm(String s) => s.replaceAll('_', '-').toLowerCase();
  final want = norm(language);
  final code = want.split('-').first;
  String codeOf(TtsVoice v) {
    final c = norm(v.locale).split('-').first;
    return _languageNames[c] ?? c;
  }

  final same = [for (final v in all) if (codeOf(v) == code) v];
  return [
    ...same.where((v) => norm(v.locale) == want),
    ...same.where((v) => norm(v.locale) != want),
  ];
}

/// What [TtsReader] needs from a speech engine.
abstract class TtsEngine {
  /// Says [text], answering when it has been said: false when it could not
  /// be, or was stopped.
  Future<bool> speak(String text);
  Future<void> stop();
}

/// The device's speech engine.
class DeviceTtsEngine implements TtsEngine {
  final FlutterTts _tts = FlutterTts();
  Completer<bool>? _speaking;
  // Set once the engine has taken the sentence. A completion or error before
  // that belongs to an earlier one.
  bool _taken = false;
  Future<void>? _stopping;
  Future<void>? _setUp;

  static bool get available => !AppPlatform.isLinux;
  static bool get _halfScale => AppPlatform.isAndroid || AppPlatform.isIOS || AppPlatform.isMacOS;

  Future<void> _init() => _setUp ??= () async {
        _tts.setCompletionHandler(() {
          if (_taken) _done(true);
        });
        _tts.setErrorHandler((message) {
          debugPrint('[Tts] engine error: $message');
          if (_taken) _done(false);
        });
        // Left on, iOS drops the audio session between sentences.
        if (AppPlatform.isIOS) await _tts.autoStopSharedSession(false);
      }();

  void _done(bool ok) {
    final speaking = _speaking;
    _speaking = null;
    _taken = false;
    if (speaking != null && !speaking.isCompleted) speaking.complete(ok);
  }

  @override
  Future<bool> speak(String text) async {
    try {
      await _init();
      await _stopping;
      _done(false);
      final done = _speaking = Completer<bool>();
      if (await _tts.speak(text) == 0) {
        _done(false);
      } else if (identical(_speaking, done)) {
        _taken = true;
      }
      return await done.future;
    } catch (e) {
      debugPrint('[Tts] speak failed: $e');
      _done(false);
      return false;
    }
  }

  @override
  Future<void> stop() {
    // A stopped sentence sends no completion, so it is ended here.
    _done(false);
    return _stopping = () async {
      try {
        await _tts.stop();
      } catch (e) {
        debugPrint('[Tts] stop failed: $e');
      }
    }();
  }

  /// False when the device has no voice for [language].
  Future<bool> configure({required String language, TtsVoice? voice, required double speed}) async {
    try {
      await _init();
      // «es-419» y parecidos no existen en muchos móviles: se prueba la
      // región habitual del idioma antes de rendirse.
      final base = language.split('-').first;
      String? usable;
      for (final candidate in {language, ttsLanguageFor(base), base}) {
        final has = await _tts.isLanguageAvailable(candidate);
        if (has != false && has != 0) {
          usable = candidate;
          break;
        }
      }
      if (usable == null) return false;
      await _tts.setLanguage(usable);
      // Si la voz guardada ya no existe o el ritmo falla, se lee con lo que haya.
      try {
        if (voice != null) await _tts.setVoice({'name': voice.name, 'locale': voice.locale});
        await _tts.setSpeechRate(ttsEngineRate(speed, halfScale: _halfScale));
      } catch (e) {
        debugPrint('[Tts] voice/rate failed: $e');
      }
    } catch (e) {
      debugPrint('[Tts] configure($language) failed: $e');
      return false;
    }
    return true;
  }

  Future<List<TtsVoice>> voices() async {
    try {
      await _init();
      return parseTtsVoices(await _tts.getVoices);
    } catch (e) {
      debugPrint('[Tts] voices failed: $e');
      return const [];
    }
  }
}

enum TtsState { idle, playing, paused }

/// Why reading stopped on its own.
enum TtsEnd { bookEnd, noText, failed }

/// Reads a book sentence by sentence from a place in it, turning into the
/// next section when one runs out.
class TtsReader extends ChangeNotifier {
  final TtsEngine engine;

  /// The sentences of [section], or of the section [atCfi] is in when
  /// [section] is -1. Null when they could not be got.
  final Future<TtsSection?> Function(int section, {String? atCfi}) load;

  /// Marks the sentence on the page, turning to it if it is elsewhere.
  final Future<void> Function(TtsSentence sentence) show;

  /// Whether the sentence starts on the page on screen.
  final Future<bool> Function(TtsSentence sentence) visible;

  final void Function(TtsEnd why) onEnd;

  /// How long the page is left to settle after the reader moves it.
  final Duration settle;

  TtsReader({
    required this.engine,
    required this.load,
    required this.show,
    required this.visible,
    required this.onEnd,
    this.settle = const Duration(milliseconds: 900),
  });

  TtsState _state = TtsState.idle;
  TtsState get state => _state;
  bool get active => _state != TtsState.idle;
  bool get playing => _state == TtsState.playing;

  TtsSection? _section;
  int _index = 0;

  TtsSentence? get current {
    final s = _section;
    return s == null || _index < 0 || _index >= s.sentences.length ? null : s.sentences[_index];
  }

  // Raised by anything that makes what was running out of date.
  int _run = 0;
  Timer? _moved;
  String? Function()? _movedTo;
  bool _closed = false;

  void _set(TtsState state) {
    if (_closed) return;
    _state = state;
    notifyListeners();
  }

  int _interrupt() {
    _moved?.cancel();
    _moved = null;
    final run = ++_run;
    unawaited(engine.stop());
    return run;
  }

  /// Starts reading at the page [cfi] is on.
  Future<void> start(String cfi) async {
    final run = _interrupt();
    _section = null;
    _set(TtsState.playing);
    if (!await _seek(cfi, run)) return;
    await _loop(run);
  }

  Future<bool> _seek(String cfi, int run) async {
    final found = await load(-1, atCfi: cfi);
    if (run != _run) return false;
    if (found == null) {
      _end(TtsEnd.failed);
      return false;
    }
    _section = found;
    _index = found.at;
    // The sentence running over from the page before would turn back to it.
    final s = current;
    if (s != null && _index + 1 < found.sentences.length && !await visible(s)) {
      if (run == _run && await visible(found.sentences[_index + 1])) _index++;
    }
    return run == _run;
  }

  void pause() {
    if (!playing) return;
    _interrupt();
    _set(TtsState.paused);
  }

  /// Carries on, from the page on screen if it is no longer the one the
  /// reading was left on.
  Future<void> resume(String? cfi) async {
    if (_state != TtsState.paused) return;
    final run = _interrupt();
    _set(TtsState.playing);
    final s = current;
    if (cfi != null && (s == null || !await visible(s))) {
      if (run != _run || !await _seek(cfi, run)) return;
    }
    if (run == _run) await _loop(run);
  }

  /// The reader turned the page or jumped: once it settles, reading goes on
  /// from what is on screen then.
  void userMoved(String? Function() cfi) {
    if (!active) return;
    _movedTo = cfi;
    final wasPlaying = playing;
    if (wasPlaying) _interrupt();
    _moved?.cancel();
    if (!wasPlaying) return;
    _moved = Timer(settle, () async {
      _moved = null;
      final run = _run;
      final s = current;
      final to = _movedTo?.call();
      if (to != null && (s == null || !await visible(s))) {
        if (run != _run || !await _seek(to, run)) return;
      }
      if (run == _run && playing) await _loop(run);
    });
  }

  /// One sentence on or back.
  Future<void> step(bool forward) async {
    if (!active || _section == null) return;
    final run = _interrupt();
    if (forward) {
      _index++;
    } else if (_index > 0) {
      _index--;
    } else {
      var n = _section!.section - 1;
      while (n >= 0) {
        final s = await load(n);
        if (run != _run) return;
        if (s == null) return _end(TtsEnd.failed);
        if (s.sentences.isNotEmpty) {
          _section = s;
          _index = s.sentences.length - 1;
          break;
        }
        n--;
      }
    }
    if (playing) return _loop(run);
    if (!await _reach(run)) return;
    await show(current!);
    if (run == _run) notifyListeners();
  }

  /// Moves past the end of a section onto the next sentence there is.
  Future<bool> _reach(int run) async {
    while (current == null) {
      final section = _section!;
      var n = section.section + 1;
      TtsSection? next;
      while (n < section.count) {
        final s = await load(n);
        if (run != _run) return false;
        if (s == null) {
          _end(TtsEnd.failed);
          return false;
        }
        if (s.sentences.isNotEmpty) {
          next = s;
          break;
        }
        n++;
      }
      if (next == null) {
        _end(section.sentences.isEmpty && section.section == 0 ? TtsEnd.noText : TtsEnd.bookEnd);
        return false;
      }
      _section = next;
      _index = 0;
    }
    return true;
  }

  Future<void> _loop(int run) async {
    while (run == _run && playing && _section != null) {
      if (!await _reach(run)) return;
      final sentence = current!;
      await show(sentence);
      if (run != _run) return;
      for (final part in splitForSpeech(sentence.text)) {
        final said = await engine.speak(part);
        if (run != _run) return;
        if (!said) return _end(TtsEnd.failed);
      }
      _index++;
    }
  }

  void _end(TtsEnd why) {
    stop();
    if (!_closed) onEnd(why);
  }

  void stop() {
    if (!active) return;
    _interrupt();
    _section = null;
    _set(TtsState.idle);
  }

  @override
  void dispose() {
    _closed = true;
    _interrupt();
    super.dispose();
  }
}
