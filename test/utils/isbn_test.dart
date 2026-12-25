import 'package:absorb/utils/isbn.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts real ISBNs however they are written', () {
    expect(normalizeIsbn('978-0-306-40615-7'), '9780306406157');
    expect(normalizeIsbn(' ISBN-13: 9780306406157 '), '9780306406157');
    expect(normalizeIsbn('0 306 40615 2'), '0306406152');
    expect(normalizeIsbn('080442957x'), '080442957X');
  });

  test('refuses bad check digits, other products and junk', () {
    expect(normalizeIsbn('9780306406158'), isNull);
    expect(normalizeIsbn('0306406153'), isNull);
    expect(normalizeIsbn('8410076472885'), isNull); // valid EAN, not a book
    expect(normalizeIsbn('978030640615'), isNull);
    expect(normalizeIsbn(''), isNull);
    expect(normalizeIsbn(null), isNull);
    expect(normalizeIsbn('X306406152'), isNull);
  });

  test('looks under both lengths for 978, one for 979', () {
    expect(isbnForms('9780306406157'), ['9780306406157', '0306406152']);
    expect(isbnForms('0306406152'), ['9780306406157', '0306406152']);
    expect(isbnForms('9791034901234').length, lessThanOrEqualTo(1));
    expect(isbnForms('9791090636071'), ['9791090636071']);
    expect(isbnForms('nope'), isEmpty);
  });
}
