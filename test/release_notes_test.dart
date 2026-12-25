import 'package:absorb/services/release_notes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const body = '<!-- es -->\n- Novedad\n\n<!-- en -->\n- New thing\n';

  test('cada idioma ve su sección', () {
    expect(localizedNotes(body, 'es'), '- Novedad');
    expect(localizedNotes(body, 'en'), '- New thing');
  });

  test('un idioma sin sección ve la inglesa', () {
    expect(localizedNotes(body, 'fr'), '- New thing');
  });

  test('sin secciones se enseña todo', () {
    expect(localizedNotes('  Arreglos\n', 'es'), 'Arreglos');
  });
}
