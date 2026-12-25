import 'package:absorb/services/ebook_cache.dart';
import 'package:absorb/services/reader_display.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a corrupt saved brightness leaves the system one', () {
    for (final raw in [null, 'x', double.nan, -1, -0.5]) {
      expect(readerBrightness(raw), isNull, reason: '$raw');
    }
  });

  test('brightness never blacks out the screen nor goes past full', () {
    expect(readerBrightness(0), minReaderBrightness);
    expect(readerBrightness(7), 1.0);
    expect(readerBrightness(double.infinity), 1.0);
    expect(readerBrightness(0.4), 0.4);
  });

  test('orientation survives unknown values', () {
    expect(parseReaderOrientation(null), isNull);
    expect(parseReaderOrientation(3), isNull);
    expect(parseReaderOrientation('sideways'), isNull);
    expect(parseReaderOrientation('landscape'), ReaderOrientation.landscape);
    expect(readerOrientations(ReaderOrientation.auto), DeviceOrientation.values);
    expect(readerOrientations(ReaderOrientation.landscape), isNot(contains(DeviceOrientation.portraitUp)));
  });

  test('FB2 and AZW open in the foliate reader', () {
    for (final f in ['fb2', 'azw', 'azw3', 'mobi']) {
      expect(readableEbookFormats, contains(f));
      expect(foliateEbookFormats, contains(f));
    }
    expect(ebookExtFromFile({'metadata': {'filename': 'Libro.FB2'}}), '.fb2');
  });
}
