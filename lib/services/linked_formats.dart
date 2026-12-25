// Un mismo libro en varios formatos llega como varias tarjetas enlazadas
// (BookOrbit no permite juntarlas en bibliotecas de un libro por fichero).
// Aquí se deja solo una; las demás se abren desde la ficha.

const _formatRank = ['m4b', 'm4a', 'mp3', 'opus', 'ogg', 'flac', 'aac', 'epub', 'kepub', 'pdf', 'azw3', 'azw', 'fb2', 'mobi', 'cbz', 'cbr', 'cb7'];

int formatRank(Iterable<dynamic> formats) {
  var best = _formatRank.length;
  for (final f in formats) {
    final i = _formatRank.indexOf('$f'.toLowerCase());
    if (i >= 0 && i < best) best = i;
  }
  return best;
}

/// Si ya se ha empezado o marcado: esa copia no se esconde nunca.
bool _started(Map<String, dynamic> card) {
  final progress = card['readingProgress'];
  if (progress is num && progress > 0) return true;
  final state = card['readStatus'];
  final status = state is Map ? state['status'] : state;
  return status != null && status != 'unread' && status != 'want_to_read';
}

/// Si otra tarjeta enlazada de la misma biblioteca es mejor que [card]. Con
/// [present], solo cuenta si esa otra está en la misma lista.
bool isSecondaryFormat(Map<String, dynamic> card, [String? libraryId, Set<String>? present]) {
  if (_started(card)) return false;
  final linked = card['linked'];
  if (linked is! Map) return false;
  final own = formatRank((card['files'] as List<dynamic>? ?? const [])
      .whereType<Map>()
      .where((f) => f['role'] == null || f['role'] == 'content' || f['role'] == 'primary')
      .map((f) => f['format']));
  final id = (card['id'] as num?)?.toInt() ?? 0;
  // Las tarjetas no siempre traen su biblioteca: vale la que se está listando.
  final library = card['libraryId'] ?? libraryId;
  if (library == null) return false;
  for (final other in (linked['books'] as List<dynamic>? ?? const []).whereType<Map>()) {
    // Sin la biblioteca de la tarjeta no se sabe si el otro está en la lista.
    if ('${other['libraryId']}' != '$library') continue;
    if (present != null && !present.contains('${other['bookId']}')) continue;
    final rank = formatRank(other['formats'] as List<dynamic>? ?? const []);
    final otherId = (other['bookId'] as num?)?.toInt() ?? 0;
    if (rank < own || (rank == own && otherId < id)) return true;
  }
  return false;
}

/// [keep] salva las que no se deben ocultar (por ejemplo, las descargadas).
List<Map<String, dynamic>> primaryFormats(Iterable<Map<String, dynamic>> cards,
        [String? libraryId, bool Function(Map<String, dynamic>)? keep, bool onlyIfPresent = false]) {
  final present = onlyIfPresent ? {for (final c in cards) '${c['id']}'} : null;
  return cards.where((c) => (keep?.call(c) ?? false) || !isSecondaryFormat(c, libraryId, present)).toList();
}
