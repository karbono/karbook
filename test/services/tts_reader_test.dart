import 'dart:async';

import 'package:absorb/services/tts_reader.dart';
import 'package:flutter_test/flutter_test.dart';

class _Engine implements TtsEngine {
  final said = <String>[];
  Completer<bool>? _speaking;

  @override
  Future<bool> speak(String text) {
    said.add(text);
    return (_speaking = Completer<bool>()).future;
  }

  @override
  Future<void> stop() async => finish(false);

  void finish([bool ok = true]) {
    final s = _speaking;
    _speaking = null;
    s?.complete(ok);
  }
}

Future<void> _tick() => Future<void>.delayed(Duration.zero);

void main() {
  group('ttsLanguageFor', () {
    test('falls back to Spanish when the book says nothing usable', () {
      for (final raw in [null, '', '  ', 'und', 'mul', '???', '1234', 'una lengua']) {
        expect(ttsLanguageFor(raw), 'es-ES', reason: '$raw');
      }
    });
    test('understands codes, names and regions', () {
      expect(ttsLanguageFor('es'), 'es-ES');
      expect(ttsLanguageFor('spa'), 'es-ES');
      expect(ttsLanguageFor('Spanish'), 'es-ES');
      expect(ttsLanguageFor('es_MX'), 'es-MX');
      expect(ttsLanguageFor('es-419'), 'es-419');
      expect(ttsLanguageFor('en-gb'), 'en-GB');
      expect(ttsLanguageFor('zh-Hans'), 'zh-CN');
      expect(ttsLanguageFor('sv'), 'sv');
    });
  });

  test('engine rate stays in range whatever was saved', () {
    expect(ttsEngineRate(1, halfScale: true), 0.5);
    expect(ttsEngineRate(1, halfScale: false), 1);
    expect(ttsEngineRate(50, halfScale: true), 1);
    expect(ttsEngineRate(-3, halfScale: false), 0.5);
    expect(ttsEngineRate(double.nan, halfScale: false), 1);
  });

  test('splitForSpeech cuts long text and drops what cannot be said', () {
    expect(splitForSpeech(''), isEmpty);
    expect(splitForSpeech(' * * * '), isEmpty);
    expect(splitForSpeech('¿Sí?'), ['¿Sí?']);
    expect(splitForSpeech('uno dos tres', max: 8), ['uno dos', 'tres']);
    final long = splitForSpeech('a' * 25, max: 10);
    expect(long.map((p) => p.length), [10, 10, 5]);
  });

  test('voices survive a broken list and match by language', () {
    expect(parseTtsVoices(null), isEmpty);
    expect(parseTtsVoices('x'), isEmpty);
    final voices = parseTtsVoices([
      {'name': 'b', 'locale': 'es-US'},
      {'name': 'a', 'locale': 'es_ES'},
      {'name': 'c', 'locale': 'en-US'},
      {'name': '', 'locale': 'es-ES'},
      {'locale': 'es-ES'},
      7,
    ]);
    expect(voices, hasLength(3));
    expect(voicesFor(voices, 'es-ES').map((v) => v.name), ['a', 'b']);
    expect(voicesFor(voices, 'fr-FR'), isEmpty);
  });

  group('TtsReader', () {
    late _Engine engine;
    late List<String> shown;
    late List<TtsEnd> ends;
    late Set<String> onPage;
    late Map<int, List<String>?> book;

    TtsReader reader() => TtsReader(
          engine: engine,
          load: (section, {atCfi}) async {
            final n = section < 0 ? int.parse(atCfi!.split('.').first) : section;
            final list = book[n];
            if (list == null) return null;
            return (
              section: n,
              count: book.length,
              at: section < 0 ? int.parse(atCfi!.split('.').last) : 0,
              sentences: [for (var i = 0; i < list.length; i++) (cfi: '$n.$i', text: list[i])],
            );
          },
          show: (s) async => shown.add(s.cfi),
          visible: (s) async => onPage.contains(s.cfi),
          onEnd: ends.add,
          settle: Duration.zero,
        );

    setUp(() {
      engine = _Engine();
      shown = [];
      ends = [];
      onPage = {'0.0'};
      book = {0: ['uno', 'dos'], 1: [], 2: ['tres']};
    });

    test('reads on across empty sections and ends at the last one', () async {
      final r = reader();
      unawaited(r.start('0.0'));
      for (var i = 0; i < 3; i++) {
        await _tick();
        engine.finish();
      }
      await _tick();
      expect(engine.said, ['uno', 'dos', 'tres']);
      expect(shown, ['0.0', '0.1', '2.0']);
      expect(ends, [TtsEnd.bookEnd]);
      expect(r.state, TtsState.idle);
    });

    test('skips the sentence running over from the page before', () async {
      onPage = {'0.1'};
      final r = reader();
      unawaited(r.start('0.0'));
      await _tick();
      expect(engine.said, ['dos']);
    });

    test('pause keeps the sentence and resume says it again', () async {
      final r = reader();
      unawaited(r.start('0.0'));
      await _tick();
      r.pause();
      await _tick();
      expect(r.state, TtsState.paused);
      expect(ends, isEmpty);
      unawaited(r.resume('0.0'));
      await _tick();
      expect(engine.said, ['uno', 'uno']);
    });

    test('a page turned by the reader moves the voice there', () async {
      final r = reader();
      unawaited(r.start('0.0'));
      await _tick();
      onPage = {'2.0'};
      r.userMoved(() => '2.0');
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(engine.said, ['uno', 'tres']);
    });

    test('a section that cannot be loaded or an engine that fails stops it', () async {
      book = {0: null};
      final r = reader();
      await r.start('0.0');
      expect(ends, [TtsEnd.failed]);
      book = {0: ['uno']};
      unawaited(r.start('0.0'));
      await _tick();
      engine.finish(false);
      await _tick();
      expect(ends, [TtsEnd.failed, TtsEnd.failed]);
      expect(r.active, isFalse);
    });

    test('a book with no text says so', () async {
      book = {0: []};
      final r = reader();
      await r.start('0.0');
      expect(ends, [TtsEnd.noText]);
    });

    test('stepping back goes to the end of the section before', () async {
      final r = reader();
      onPage = {'2.0'};
      unawaited(r.start('2.0'));
      await _tick();
      unawaited(r.step(false));
      await _tick();
      expect(engine.said.last, 'dos');
    });

    test('nothing is said after dispose', () async {
      final r = reader();
      unawaited(r.start('0.0'));
      await _tick();
      r.dispose();
      await _tick();
      expect(engine.said, ['uno']);
      expect(ends, isEmpty);
    });
  });
}
