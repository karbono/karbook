import 'package:absorb/widgets/personal_rating_stars.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a tap gives halves within 0.5 to 5', () {
    expect(ratingAt(-3, 170), 0.5);
    expect(ratingAt(0, 170), 0.5);
    expect(ratingAt(17, 170), 0.5);
    expect(ratingAt(18, 170), 1.0);
    expect(ratingAt(170, 170), 5.0);
    expect(ratingAt(999, 170), 5.0);
    expect(ratingAt(10, 0), 0.5);
  });
}
