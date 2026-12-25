import 'dart:typed_data';

import 'package:absorb/services/barcode_decoder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zxing_lib/oned.dart';
import 'package:zxing_lib/zxing.dart';

/// A camera plane with the barcode for [code] in it, padded rows and all.
Uint8List _plane(String code, {required int width, required int height, required int stride, bool turned = false}) {
  final size = width < height ? width : height;
  final bars = EAN13Writer().encode(code, BarcodeFormat.ean13, size, size);
  final out = Uint8List(stride * height)..fillRange(0, stride * height, 255);
  final left = (width - size) ~/ 2;
  final top = (height - size) ~/ 2;
  for (var y = 0; y < size; y++) {
    for (var x = 0; x < size; x++) {
      if (turned ? bars.get(y, x) : bars.get(x, y)) out[(top + y) * stride + left + x] = 0;
    }
  }
  return out;
}

void main() {
  for (final turned in [false, true]) {
    test('reads an ISBN barcode ${turned ? 'turned a quarter' : 'level'}', () {
      final plane = _plane('9780306406157', width: 400, height: 300, stride: 416, turned: turned);
      final frame = cropGray(plane, width: 400, height: 300, rowStride: 416)!;
      expect(decodeIsbn(frame), '9780306406157');
    });
  }

  test('ignores a barcode that is not a book', () {
    final plane = _plane('8410076472885', width: 300, height: 300, stride: 300);
    expect(decodeIsbn(cropGray(plane, width: 300, height: 300, rowStride: 300)!), isNull);
  });

  test('a blank frame reads as nothing', () {
    expect(decodeIsbn(GrayFrame(Uint8List(100 * 100), 100, 100)), isNull);
  });

  test('refuses planes that do not match their sizes', () {
    expect(cropGray(Uint8List(100), width: 400, height: 300, rowStride: 400), isNull);
    expect(cropGray(Uint8List(120000), width: 400, height: 300, rowStride: 399), isNull);
    expect(cropGray(Uint8List(0), width: 0, height: 0, rowStride: 0), isNull);
    // BGRA: four bytes a pixel, last row without padding.
    expect(cropGray(Uint8List(64 * 9 + 40), width: 10, height: 10, rowStride: 64, pixelStride: 4), isNotNull);
  });
}
