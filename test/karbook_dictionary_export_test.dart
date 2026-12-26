import 'package:flutter_test/flutter_test.dart';
import 'package:absorb/services/dictionary_service.dart';
import 'package:absorb/services/ebook_annotation_service.dart';
import 'package:absorb/services/highlights_export.dart';

const _banco = '''
== Español ==

=== Etimología 1 ===
Del francés antiguo bank.

==== Sustantivo masculino ====
banco ¦ plural: bancos

1
Empresa que ofrece servicios monetarios.
Ejemplo: 
2
Mueble alargado.
Sinónimo: banca.
3 Náutica
En las galeras: Asiento de los remeros.
Ámbito: Argentina.

==== Traducciones ====

== Inglés ==

==== Verbo ====
1
Alojar.

== Referencias y notas ==
''';

void main() {
  test('reads senses, synonyms and labels from es.wiktionary', () {
    final m = DictionaryService.parseSpanishExtract(_banco);
    expect(m.map((e) => e.partOfSpeech), ['Sustantivo masculino', 'Verbo']);
    expect(m.first.language, isNull);
    expect(m.last.language, 'Inglés');
    expect(m.first.definitions.map((d) => d.definition), [
      'Empresa que ofrece servicios monetarios.',
      'Mueble alargado.',
      '(Náutica) En las galeras: Asiento de los remeros. [Argentina]',
    ]);
    expect(m.first.synonyms, ['banca']);
    expect(DictionaryService.parseSpanishExtract(''), isEmpty);
  });

  test('a highlight without chapter does not hang from another one', () {
    EbookAnnotation h(String text, int ts, String? chapter) => EbookAnnotation(
        id: '$ts',
        type: AnnotationType.highlight,
        cfi: 'c',
        selectedText: text,
        chapter: chapter,
        createdAt: DateTime.fromMillisecondsSinceEpoch(ts));
    final md = highlightsMarkdown([
      ExportBook('L', null, [h('a', 1, 'Uno'), h('suelta', 2, null)]),
    ], noteLabel: 'Nota');
    expect(md, '# L\n\n> suelta\n\n## Uno\n\n> a\n\n');
  });

  test('exports quotes oldest first with chapter and note', () {
    EbookAnnotation h(String text, int ts, {String? note, String? chapter}) =>
        EbookAnnotation(
          id: '$ts',
          type: AnnotationType.highlight,
          cfi: 'c',
          selectedText: text,
          note: note,
          chapter: chapter,
          createdAt: DateTime.fromMillisecondsSinceEpoch(ts),
        );
    final md = highlightsMarkdown([
      ExportBook('Libro', 'Autora', [
        h('segunda', 2, chapter: 'Uno'),
        h('primera\nlínea', 1, chapter: 'Uno', note: 'ojo'),
      ]),
      const ExportBook('Vacío', null, []),
    ], noteLabel: 'Nota');
    expect(md, '# Libro\n*Autora*\n\n## Uno\n\n> primera\n> línea\n\nNota: ojo\n\n> segunda\n\n');
  });
}
