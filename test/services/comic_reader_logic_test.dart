import 'dart:io';

import 'package:absorb/services/comic_offline.dart';
import 'package:absorb/services/comic_prefs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('comicSpreads', () {
    test('cover alone, then pairs, shifted leaves the second alone too', () {
      expect(comicSpreads(5, doublePage: true), [[0], [1, 2], [3, 4]]);
      expect(comicSpreads(5, doublePage: true, shift: true), [[0], [1], [2, 3], [4]]);
      expect(comicSpreads(3), [[0], [1], [2]]);
    });

    test('empty and tiny books', () {
      expect(comicSpreads(0, doublePage: true, shift: true), isEmpty);
      expect(comicSpreads(-1), isEmpty);
      expect(comicSpreads(1, doublePage: true, shift: true), [[0]]);
      expect(comicSpreads(2, doublePage: true), [[0], [1]]);
    });

    test('every page appears once', () {
      for (var n = 1; n < 12; n++) {
        for (final shift in [false, true]) {
          expect(comicSpreads(n, doublePage: true, shift: shift).expand((s) => s), List.generate(n, (i) => i));
        }
      }
    });

    test('finds and clamps the spread of a page', () {
      final s = comicSpreads(5, doublePage: true);
      expect(comicSpreadOf(s, 2), 1);
      expect(comicSpreadOf(s, -3), 0);
      expect(comicSpreadOf(s, 99), 2);
      expect(comicSpreadOf(const [], 4), 0);
    });
  });

  group('preferences', () {
    test('later layers win and junk is ignored', () {
      final s = ComicSettings.fromLayers([
        {'direction': 'rtl', 'fitMode': 'fit-width'},
        {'fitMode': 'huge', 'scrollMode': 'infinite', 'bgColor': 'white'},
      ]);
      expect((s.rtl, s.fit, s.mode), (true, ComicFit.width, ComicMode.webtoon));
      expect(comicCleanValues('nonsense'), isEmpty);
      expect(comicCleanValues({'direction': 1}), isEmpty);
    });

    test('corrupt stored layers read as empty', () {
      for (final raw in [null, '', '[]', '{', '{"values":3,"dirty":"x"}']) {
        final layer = ComicPrefLayer.decode(raw);
        expect(layer.values, isEmpty);
        expect(layer.dirty, isEmpty);
      }
      // A dirty key with no value must not survive to be sent.
      expect(ComicPrefLayer.decode('{"values":{},"dirty":["direction"]}').pending, isEmpty);
    });

    test('the server wins except for what it has not been told', () {
      final layer = ComicPrefLayer(values: {'fitMode': 'actual'});
      layer.set({'direction': 'rtl'});
      layer.takeServer({'direction': 'ltr', 'viewMode': 'two-page'});
      expect(layer.values, {'direction': 'rtl', 'viewMode': 'two-page'});
    });

    test('a change made while sending stays pending', () {
      final layer = ComicPrefLayer()..set({'direction': 'rtl'});
      final sending = layer.pending;
      layer.set({'direction': 'ltr'});
      layer.sent(sending);
      expect(layer.pending, {'direction': 'ltr'});
    });
  });

  group('offline pages', () {
    late Directory root;
    setUp(() => root = Directory.systemTemp.createTempSync('comic'));
    tearDown(() => root.deleteSync(recursive: true));
    Directory dir() => Directory('${root.path}/7.pages');
    Future<void> write(Future<List<int>> Function(int) page, {String version = 'a', bool Function()? cancelled}) =>
        writeComicPages(dir(), fileId: '3', version: version, count: 3, page: page, cancelled: cancelled ?? () => false);

    test('an interrupted fetch is not readable and carries on', () async {
      await expectLater(write((i) async => i == 2 ? throw const SocketException('gone') : [1]), throwsException);
      expect(readComicPages(dir(), '3'), isNull);
      final asked = <int>[];
      await write((i) async {
        asked.add(i);
        return [1];
      });
      expect(asked, [2]);
      expect(readComicPages(dir(), '3')!.paths, hasLength(3));
      expect(readComicPages(dir(), '4'), isNull);
    });

    test('a new copy on the server replaces every page', () async {
      await write((_) async => [1]);
      await write((_) async => [2, 2], version: 'b');
      final pages = readComicPages(dir(), '3')!;
      expect(pages.version, 'b');
      expect(pages.paths.map((p) => File(p).lengthSync()), everyElement(2));
    });

    test('empty pages and missing files do not pass', () async {
      await expectLater(write((_) async => []), throwsFormatException);
      await write((_) async => [1]);
      File(readComicPages(dir(), '3')!.paths[1]).deleteSync();
      expect(readComicPages(dir(), '3'), isNull);
    });

    test('a removed download is not brought back', () async {
      var removed = false;
      await write((i) async {
        if (i == 1) {
          dir().deleteSync(recursive: true);
          removed = true;
        }
        return [1];
      }, cancelled: () => removed);
      expect(dir().existsSync(), isFalse);
    });
  });
}
