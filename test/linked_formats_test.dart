import 'package:absorb/services/linked_formats.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> card(int id, String format, List<Map<String, dynamic>> others, {int lib = 1}) => {
      'id': id,
      'libraryId': lib,
      'files': [
        {'format': format, 'role': 'content'}
      ],
      if (others.isNotEmpty) 'linked': {'books': others},
    };

Map<String, dynamic> other(int id, String format, {int lib = 1}) => {
      'bookId': id,
      'libraryId': lib,
      'formats': [format],
    };

void main() {
  test('entre epub y pdf enlazados queda el epub', () {
    final epub = card(49, 'epub', [other(51, 'pdf')]);
    final pdf = card(51, 'pdf', [other(49, 'epub')]);
    expect(primaryFormats([pdf, epub]).map((c) => c['id']), [49]);
  });

  test('mismo formato: queda el más antiguo', () {
    final a = card(1, 'epub', [other(2, 'epub')]);
    final b = card(2, 'epub', [other(1, 'epub')]);
    expect(primaryFormats([a, b]).map((c) => c['id']), [1]);
  });

  test('no se oculta si el otro está en otra biblioteca o no hay enlace', () {
    final pdf = card(51, 'pdf', [other(49, 'epub', lib: 2)]);
    expect(primaryFormats([pdf, card(3, 'mobi', [])]).length, 2);
  });

  test('el audio nunca queda escondido tras un ebook', () {
    final mp3 = card(5, 'mp3', [other(4, 'epub')]);
    final epub = card(4, 'epub', [other(5, 'mp3')]);
    expect(primaryFormats([epub, mp3]).map((c) => c['id']), [5]);
  });

  test('sin biblioteca en la tarjeta vale la que se lista', () {
    final pdf = card(51, 'pdf', [other(49, 'epub')])..remove('libraryId');
    expect(primaryFormats([pdf], '1'), isEmpty);
    expect(primaryFormats([pdf]), [pdf]);
  });

  test('lo empezado, terminado o descargado no se esconde', () {
    final epub = other(49, 'epub');
    expect(primaryFormats([card(51, 'pdf', [epub])..['readingProgress'] = 12]).length, 1);
    expect(primaryFormats([card(51, 'pdf', [epub])..['readStatus'] = {'status': 'read'}]).length, 1);
    expect(primaryFormats([card(51, 'pdf', [epub])..['readStatus'] = {'status': 'unread'}]), isEmpty);
    expect(primaryFormats([card(51, 'pdf', [epub])], null, (c) => c['id'] == 51).length, 1);
  });

  test('en series y búsquedas no desaparece si el bueno no está en la lista', () {
    final pdf = card(51, 'pdf', [other(49, 'epub')]);
    expect(primaryFormats([pdf], null, null, true), [pdf]);
    final epub = card(49, 'epub', [other(51, 'pdf')]);
    expect(primaryFormats([pdf, epub], null, null, true), [epub]);
  });
}
