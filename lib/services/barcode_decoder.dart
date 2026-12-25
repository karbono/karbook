import 'dart:math' as math;
import 'dart:typed_data';

import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/oned.dart';
import 'package:zxing_lib/zxing.dart';

import '../utils/isbn.dart';

/// One camera frame's brightness, one byte per pixel.
class GrayFrame {
  final Uint8List pixels;
  final int width;
  final int height;

  const GrayFrame(this.pixels, this.width, this.height);
}

/// The middle of a camera plane as a [GrayFrame]. [rowStride] is the bytes per
/// row and may be wider than the picture; [pixelStride] is 1 for a Y plane and
/// 4 for BGRA, whose green byte stands for brightness. Null when the plane is
/// shorter than its own numbers say.
GrayFrame? cropGray(Uint8List plane,
    {required int width, required int height, required int rowStride, int pixelStride = 1}) {
  if (width < 8 || height < 8 || pixelStride < 1 || rowStride < width * pixelStride) return null;
  // The last row may come without its padding.
  if (plane.length < rowStride * (height - 1) + width * pixelStride) return null;
  // A square from the middle holds the barcode whichever way the phone is.
  final side = math.min(width, height);
  final left = (width - side) ~/ 2;
  final top = (height - side) ~/ 2;
  final offset = pixelStride == 4 ? 1 : 0;
  final out = Uint8List(side * side);
  for (var y = 0; y < side; y++) {
    final row = (top + y) * rowStride + left * pixelStride + offset;
    for (var x = 0; x < side; x++) {
      out[y * side + x] = plane[row + x * pixelStride];
    }
  }
  return GrayFrame(out, side, side);
}

GrayFrame _rotated(GrayFrame f) {
  final out = Uint8List(f.pixels.length);
  for (var y = 0; y < f.height; y++) {
    for (var x = 0; x < f.width; x++) {
      out[x * f.height + (f.height - 1 - y)] = f.pixels[y * f.width + x];
    }
  }
  return GrayFrame(out, f.height, f.width);
}

String? _read(GrayFrame f) {
  try {
    final source = PlanarYUVLuminanceSource(f.pixels, f.width, f.height);
    final result = EAN13Reader()
        .decode(BinaryBitmap(GlobalHistogramBinarizer(source)), const DecodeHint(tryHarder: false));
    return normalizeIsbn(result.text);
  } catch (_) {
    // No barcode in this frame, which is most of them.
    return null;
  }
}

/// The book ISBN in [frame], with the bars either way up, or null.
String? decodeIsbn(GrayFrame frame) {
  final turned = _rotated(frame);
  return _read(frame) ?? _read(turned) ?? _read(_rotated(turned)) ?? _read(_rotated(_rotated(turned)));
}
