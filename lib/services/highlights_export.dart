import 'ebook_annotation_service.dart';

/// One book's highlights as they go into the exported file.
class ExportBook {
  final String title;
  final String? author;
  final List<EbookAnnotation> highlights;
  const ExportBook(this.title, this.author, this.highlights);
}

/// Markdown with a section per book, oldest highlight first: the quote, its
/// chapter and the reader's note.
String highlightsMarkdown(List<ExportBook> books, {required String noteLabel}) {
  String oneLine(String s) => s.replaceAll(RegExp(r'\s*\n\s*'), ' ').trim();
  final out = StringBuffer();
  for (final book in books) {
    if (book.highlights.isEmpty) continue;
    out.writeln('# ${oneLine(book.title)}');
    final author = book.author;
    if (author != null && author.isNotEmpty) out.writeln('*${oneLine(author)}*');
    out.writeln();
    final ordered = [...book.highlights]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    // grouped by chapter in order of first highlight; those without a chapter
    // go first, so they never end up under somebody else's heading
    final byChapter = <String, List<EbookAnnotation>>{'': []};
    for (final h in ordered) {
      byChapter.putIfAbsent(h.chapter ?? '', () => []).add(h);
    }
    String? chapter;
    for (final h in byChapter.values.expand((list) => list)) {
      final quote = h.selectedText?.trim() ?? '';
      final note = h.note?.trim() ?? '';
      if (quote.isEmpty && note.isEmpty) continue;
      if (h.chapter != null && h.chapter!.isNotEmpty && h.chapter != chapter) {
        chapter = h.chapter;
        out.writeln('## ${oneLine(chapter!)}');
        out.writeln();
      }
      for (final line in quote.split('\n')) {
        if (line.trim().isNotEmpty) out.writeln('> ${line.trim()}');
      }
      if (note.isNotEmpty) {
        if (quote.isNotEmpty) out.writeln();
        out.writeln('$noteLabel: ${oneLine(note)}');
      }
      out.writeln();
    }
  }
  return out.toString();
}
