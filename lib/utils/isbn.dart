/// ISBN reading and checking, for the barcode scanner and the typed entry.
library;

/// [raw] as a bare ISBN-13 or ISBN-10 (hyphens and spaces removed, X upper
/// case) when its check digit is right, else null.
String? normalizeIsbn(String? raw) {
  if (raw == null) return null;
  var s = raw.trim().toUpperCase();
  s = s.replaceFirst(RegExp(r'^ISBN(-1[03])?\s*:?\s*'), '');
  s = s.replaceAll(RegExp(r'[\s\-]'), '');
  if (RegExp(r'^\d{13}$').hasMatch(s)) {
    // Only the 978 and 979 prefixes are books; any other EAN is a product.
    if (!s.startsWith('978') && !s.startsWith('979')) return null;
    return _ean13Check(s.substring(0, 12)) == s[12] ? s : null;
  }
  if (RegExp(r'^\d{9}[\dX]$').hasMatch(s)) {
    return _isbn10Check(s.substring(0, 9)) == s[9] ? s : null;
  }
  return null;
}

/// Every way a book with this valid ISBN may have it stored: itself and, for
/// 978 numbers, the other length.
List<String> isbnForms(String isbn) {
  final s = normalizeIsbn(isbn);
  if (s == null) return const [];
  if (s.length == 10) {
    final body = '978${s.substring(0, 9)}';
    return ['$body${_ean13Check(body)}', s];
  }
  if (!s.startsWith('978')) return [s];
  final body = s.substring(3, 12);
  return [s, '$body${_isbn10Check(body)}'];
}

String _ean13Check(String first12) {
  var sum = 0;
  for (var i = 0; i < 12; i++) {
    sum += int.parse(first12[i]) * (i.isEven ? 1 : 3);
  }
  return '${(10 - sum % 10) % 10}';
}

String _isbn10Check(String first9) {
  var sum = 0;
  for (var i = 0; i < 9; i++) {
    sum += int.parse(first9[i]) * (10 - i);
  }
  final check = (11 - sum % 11) % 11;
  return check == 10 ? 'X' : '$check';
}
