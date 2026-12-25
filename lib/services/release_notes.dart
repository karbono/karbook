// Las notas de cada release traen una sección por idioma:
//   <!-- es -->  ...  <!-- en -->  ...
// Se enseña la del idioma de la app; si no hay, la inglesa; si no hay
// secciones, el texto entero.

final _marker = RegExp(r'<!--\s*([a-z]{2})\s*-->', caseSensitive: false);

String localizedNotes(String body, String languageCode) {
  final marks = _marker.allMatches(body).toList();
  if (marks.isEmpty) return body.trim();
  final sections = <String, String>{
    for (var i = 0; i < marks.length; i++)
      marks[i].group(1)!.toLowerCase():
          body.substring(marks[i].end, i + 1 < marks.length ? marks[i + 1].start : body.length).trim(),
  };
  return sections[languageCode.toLowerCase()] ?? sections['en'] ?? sections.values.first;
}
