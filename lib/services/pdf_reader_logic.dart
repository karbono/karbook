import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui';

/// The PDF reader's pure logic: preferences, page layout, search stepping,
/// page colors and bookmark bookkeeping.

enum PdfTint { normal, night, sepia }

class PdfReaderPrefs {
  /// Page by page instead of one continuous scroll.
  final bool paged;

  /// Pages fill the width instead of fitting whole on screen.
  final bool fitWidth;

  /// Two pages side by side while the screen is wider than tall.
  final bool spread;
  final PdfTint tint;

  const PdfReaderPrefs({
    this.paged = false,
    this.fitWidth = true,
    this.spread = false,
    this.tint = PdfTint.normal,
  });

  PdfReaderPrefs copyWith({bool? paged, bool? fitWidth, bool? spread, PdfTint? tint}) => PdfReaderPrefs(
        paged: paged ?? this.paged,
        fitWidth: fitWidth ?? this.fitWidth,
        spread: spread ?? this.spread,
        tint: tint ?? this.tint,
      );

  String encode() => jsonEncode({'paged': paged, 'fitWidth': fitWidth, 'spread': spread, 'tint': tint.name});

  /// Anything missing or unreadable falls back to its default.
  static PdfReaderPrefs decode(String? raw) {
    const d = PdfReaderPrefs();
    if (raw == null || raw.isEmpty) return d;
    try {
      final j = jsonDecode(raw);
      if (j is! Map) return d;
      bool flag(String k, bool or) => j[k] is bool ? j[k] as bool : or;
      return PdfReaderPrefs(
        paged: flag('paged', d.paged),
        fitWidth: flag('fitWidth', d.fitWidth),
        spread: flag('spread', d.spread),
        tint: PdfTint.values.asNameMap()[j['tint']] ?? d.tint,
      );
    } catch (_) {
      return d;
    }
  }
}

/// Page indexes (from 0) shown together. In a spread the cover stands alone,
/// so left and right pages pair up as in print.
List<List<int>> pdfRows(int count, {required bool spread}) {
  if (count <= 0) return const [];
  if (!spread) return [for (var i = 0; i < count; i++) [i]];
  return [
    [0],
    for (var i = 1; i < count; i += 2) [i, if (i + 1 < count) i + 1],
  ];
}

int pdfRowOf(List<List<int>> rows, int index) {
  final at = rows.indexWhere((r) => r.contains(index));
  if (at >= 0) return at;
  return index <= 0 || rows.isEmpty ? 0 : rows.length - 1;
}

class PdfLayoutResult {
  final List<Rect> pages;
  final Size document;
  final List<List<int>> rows;
  const PdfLayoutResult(this.pages, this.document, this.rows);
}

/// Lays pages out in screen units, so a zoom of 1 is the chosen fit. Paged
/// gives each row a slot one screen wide; otherwise rows stack downwards.
PdfLayoutResult pdfLayout({
  required List<Size> pages,
  required Size view,
  required bool paged,
  required bool fitWidth,
  required bool spread,
  double margin = 8,
}) {
  final rows = pdfRows(pages.length, spread: spread);
  final viewW = view.width.isFinite && view.width > 0 ? view.width : 1.0;
  final viewH = view.height.isFinite && view.height > 0 ? view.height : 1.0;
  final availW = math.max(1.0, viewW - margin * 2);
  final availH = math.max(1.0, viewH - margin * 2);
  double positive(double v) => v.isFinite && v > 0 ? v : 1.0;

  final sized = <({List<Size> pages, double width, double height})>[];
  for (final row in rows) {
    final height = row.map((i) => positive(pages[i].height)).reduce(math.max);
    final scaled = [
      for (final i in row) Size(positive(pages[i].width) * height / positive(pages[i].height), height),
    ];
    final width = scaled.fold(0.0, (w, s) => w + s.width);
    // A lone page in a spread keeps the size of one half.
    final fitted = spread && row.length == 1 && width < height * 1.2 ? width * 2 : width;
    var scale = availW / fitted;
    if (!fitWidth) scale = math.min(scale, availH / height);
    sized.add((
      pages: [for (final s in scaled) Size(s.width * scale, s.height * scale)],
      width: width * scale,
      height: height * scale,
    ));
  }

  final rects = List<Rect>.filled(pages.length, Rect.zero);
  var y = margin;
  var tallest = viewH;
  for (var r = 0; r < rows.length; r++) {
    final row = sized[r];
    var x = (paged ? r * viewW : 0) + (viewW - row.width) / 2;
    final top = paged ? math.max(margin, (viewH - row.height) / 2) : y;
    for (var n = 0; n < rows[r].length; n++) {
      final s = row.pages[n];
      rects[rows[r][n]] = Rect.fromLTWH(x, top, s.width, s.height);
      x += s.width;
    }
    y += row.height + margin;
    tallest = math.max(tallest, row.height + margin * 2);
  }
  final document = paged
      ? Size(viewW * math.max(1, rows.length), tallest)
      : Size(viewW, y);
  return PdfLayoutResult(rects, document, rows);
}

/// The page number (from 1) being read, as the first page of its row. Paged,
/// it is the slot in the middle of the screen. Scrolling, it is the first one
/// still mostly on screen, so going to a page always reports that page however
/// short the pages are; once the end is on screen it is the last one.
int pdfCurrentPage(Rect visible, List<Rect> pages, List<List<int>> rows, {required bool paged}) {
  if (pages.isEmpty) return 1;
  var best = 0;
  if (paged) {
    var bestDistance = double.infinity;
    final x = visible.center.dx;
    for (var i = 0; i < pages.length; i++) {
      final d = math.max(0.0, math.max(pages[i].left - x, x - pages[i].right));
      if (d < bestDistance) {
        bestDistance = d;
        best = i;
      }
    }
  } else if (visible.top > 0 && visible.bottom >= pages.last.bottom - 1) {
    best = pages.length - 1;
  } else {
    final at = pages.indexWhere((r) => r.bottom - visible.top > math.min(r.height, visible.height) / 2);
    best = at < 0 ? pages.length - 1 : at;
  }
  if (rows.isEmpty) return best + 1;
  return rows[pdfRowOf(rows, best)].first + 1;
}

/// The search result [delta] steps from [current], wrapping at both ends.
/// Null when there are none.
int? pdfStepMatch(int? current, int delta, int count) {
  if (count <= 0) return null;
  if (current == null) return delta < 0 ? count - 1 : 0;
  return (current + delta) % count;
}

/// Where a new search starts: the first result on [page] or after it, else
/// the first of all. [pages] holds each result's page number, in order.
int? pdfFirstMatchFrom(List<int> pages, int page) {
  if (pages.isEmpty) return null;
  final at = pages.indexWhere((p) => p >= page);
  return at < 0 ? 0 : at;
}

/// The page number typed by the reader, or null when it names no page.
int? pdfParsePage(String text, int count) {
  final n = int.tryParse(text.trim());
  return n == null || n < 1 || n > count ? null : n;
}

/// The color filter over the pages. Night turns white paper near black and
/// black ink light grey; sepia tints white to cream and leaves black alone.
List<double> pdfTintMatrix(PdfTint tint) {
  List<double> matrix(double r, double g, double b, double or, double og, double ob) => [
        r, 0, 0, 0, or, //
        0, g, 0, 0, og, //
        0, 0, b, 0, ob, //
        0, 0, 0, 1, 0,
      ];
  const night = -(224 - 18) / 255;
  return switch (tint) {
    PdfTint.normal => matrix(1, 1, 1, 0, 0, 0),
    PdfTint.night => matrix(night, night, night, 224, 224, 224),
    PdfTint.sepia => matrix(244 / 255, 236 / 255, 216 / 255, 0, 0, 0),
  };
}

/// A PDF page bookmark as kept on the phone, tied to the file it was made in.
String pdfBookmarkKey(String fileId, int page) => 'pdf:$fileId:$page';

int? pdfBookmarkPage(String fileId, String key) {
  final prefix = 'pdf:$fileId:';
  if (!key.startsWith(prefix)) return null;
  final n = int.tryParse(key.substring(prefix.length));
  return n == null || n < 1 ? null : n;
}

/// How to square the phone's bookmarks with the server's.
class PdfBookmarkPlan {
  /// Local ids deleted elsewhere.
  final List<String> drop;

  /// Local bookmarks the server hasn't had.
  final List<({String id, int page})> push;

  /// Server bookmarks new to the phone.
  final List<({String serverId, int page})> add;

  const PdfBookmarkPlan(this.drop, this.push, this.add);
}

PdfBookmarkPlan pdfBookmarkPlan(
  List<({String id, String? serverId, int page})> local,
  List<({String serverId, int page})> server,
) {
  final onServer = {for (final s in server) s.serverId};
  final onPhone = {for (final l in local) ?l.serverId};
  final localOnly = {for (final l in local) if (l.serverId == null) l.page};
  return PdfBookmarkPlan(
    [for (final l in local) if (l.serverId != null && !onServer.contains(l.serverId)) l.id],
    // The server answers a page it already holds with that bookmark's id, so
    // pushing also links the two.
    [for (final l in local) if (l.serverId == null) (id: l.id, page: l.page)],
    [for (final s in server) if (!onPhone.contains(s.serverId) && !localOnly.contains(s.page)) s],
  );
}

/// Feeds passwords to the PDF engine, which asks again after each wrong one.
class PdfPasswordAttempts {
  /// The last password that was handed over, tried first on a reload.
  String? _last;
  bool _replayed = false;
  bool _asked = false;

  /// [ask] shows the prompt; its flag says the previous try was wrong.
  Future<String?> next(Future<String?> Function(bool wrong) ask) async {
    if (!_replayed && !_asked && _last != null) {
      _replayed = true;
      return _last;
    }
    final typed = await ask(_asked || _replayed);
    _asked = typed != null;
    if (typed != null) _last = typed;
    return typed;
  }

  /// A load finished or is starting over.
  void reset() {
    _replayed = false;
    _asked = false;
  }
}
