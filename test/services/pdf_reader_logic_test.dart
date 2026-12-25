import 'dart:ui';

import 'package:absorb/services/pdf_reader_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('preferences', () {
    test('survive a round trip', () {
      const p = PdfReaderPrefs(paged: true, fitWidth: false, spread: true, tint: PdfTint.sepia);
      final back = PdfReaderPrefs.decode(p.encode());
      expect([back.paged, back.fitWidth, back.spread, back.tint], [true, false, true, PdfTint.sepia]);
    });

    test('corrupt or foreign values fall back to defaults', () {
      for (final raw in [null, '', '{', '[1]', '3', '{"paged":"yes","tint":"purple","fitWidth":1}']) {
        final p = PdfReaderPrefs.decode(raw);
        expect([p.paged, p.fitWidth, p.spread, p.tint], [false, true, false, PdfTint.normal], reason: '$raw');
      }
    });
  });

  group('rows', () {
    test('cover stands alone and a last odd page too', () {
      expect(pdfRows(0, spread: true), isEmpty);
      expect(pdfRows(1, spread: true), [[0]]);
      expect(pdfRows(4, spread: true), [[0], [1, 2], [3]]);
      expect(pdfRows(2, spread: false), [[0], [1]]);
      expect(pdfRowOf(pdfRows(4, spread: true), 2), 1);
      expect(pdfRowOf(pdfRows(4, spread: true), 99), 2);
      expect(pdfRowOf(const [], 3), 0);
    });
  });

  group('layout', () {
    const view = Size(400, 800);
    const a4 = Size(595, 842);

    test('continuous fit width stacks pages the width of the screen', () {
      final r = pdfLayout(pages: [a4, a4], view: view, paged: false, fitWidth: true, spread: false);
      expect(r.pages[0].width, closeTo(384, 0.01));
      expect(r.pages[1].top, greaterThan(r.pages[0].bottom));
      expect(r.document.width, 400);
    });

    test('paged gives every page its own screen, whole when fit to page', () {
      final r = pdfLayout(
          pages: [a4, const Size(200, 2000)], view: view, paged: true, fitWidth: false, spread: false);
      expect(r.document, const Size(800, 800));
      expect(r.pages[1].left, greaterThanOrEqualTo(400));
      expect(r.pages[1].right, lessThanOrEqualTo(800));
      expect(r.pages[1].height, closeTo(784, 0.01));
    });

    test('a spread shows both pages side by side, the cover at half size', () {
      final r = pdfLayout(
          pages: [a4, a4, a4], view: const Size(1200, 700), paged: true, fitWidth: true, spread: true);
      expect(r.pages[1].right, closeTo(r.pages[2].left, 0.01));
      expect(r.pages[0].width, closeTo(r.pages[1].width, 0.01));
    });

    test('no pages, a zero screen or zero sized pages do not break it', () {
      expect(pdfLayout(pages: [], view: view, paged: true, fitWidth: true, spread: true).pages, isEmpty);
      final r = pdfLayout(pages: [Size.zero], view: Size.zero, paged: false, fitWidth: false, spread: false);
      expect(r.pages[0].width.isFinite && r.pages[0].height.isFinite, isTrue);
    });
  });

  group('current page', () {
    final r = pdfLayout(
        pages: List.filled(3, const Size(100, 40)),
        view: const Size(100, 200),
        paged: false,
        fitWidth: true,
        spread: false);

    test('is the page scrolled to even when several fit, and the last one at the end', () {
      expect(pdfCurrentPage(const Rect.fromLTWH(0, 0, 100, 200), r.pages, r.rows, paged: false), 1);
      final second = Rect.fromLTWH(0, r.pages[1].top - 8, 100, 60);
      expect(pdfCurrentPage(second, r.pages, r.rows, paged: false), 2);
      final end = Rect.fromLTWH(0, r.document.height - 90, 100, 90);
      expect(pdfCurrentPage(end, r.pages, r.rows, paged: false), 3);
    });

    test('empty document is page 1', () {
      expect(pdfCurrentPage(Rect.zero, const [], const [], paged: true), 1);
    });
  });

  test('search stepping wraps and copes with no results', () {
    expect(pdfStepMatch(null, 1, 0), isNull);
    expect(pdfStepMatch(null, -1, 3), 2);
    expect(pdfStepMatch(2, 1, 3), 0);
    expect(pdfStepMatch(0, -1, 3), 2);
    expect(pdfFirstMatchFrom([], 4), isNull);
    expect(pdfFirstMatchFrom([1, 5, 9], 4), 1);
    expect(pdfFirstMatchFrom([1, 2], 4), 0);
  });

  test('typed page numbers outside the document are refused', () {
    expect(pdfParsePage(' 3 ', 10), 3);
    for (final t in ['', '0', '11', '-1', '2.5', 'x']) {
      expect(pdfParsePage(t, 10), isNull, reason: t);
    }
  });

  test('night darkens white paper and lightens black ink', () {
    final m = pdfTintMatrix(PdfTint.night);
    expect(m.length, 20);
    expect(m[0] * 255 + m[4], closeTo(18, 0.01));
    expect(m[4], 224);
  });

  test('bookmark keys are read back only for their own file', () {
    expect(pdfBookmarkPage('7', pdfBookmarkKey('7', 12)), 12);
    for (final k in ['pdf:8:12', 'page:12', 'pdf:7:', 'pdf:7:0', 'epubcfi(/6/2)']) {
      expect(pdfBookmarkPage('7', k), isNull, reason: k);
    }
  });

  test('bookmark sync drops, sends and takes the right ones', () {
    final plan = pdfBookmarkPlan(
      [(id: 'a', serverId: '1', page: 1), (id: 'b', serverId: '2', page: 2), (id: 'c', serverId: null, page: 3)],
      [(serverId: '1', page: 1), (serverId: '5', page: 3), (serverId: '6', page: 9)],
    );
    expect(plan.drop, ['b']);
    expect(plan.push, [(id: 'c', page: 3)]);
    expect(plan.add, [(serverId: '6', page: 9)]);
  });

  test('passwords: ask, flag the wrong one, replay on reload, stop on cancel', () async {
    final p = PdfPasswordAttempts();
    final flags = <bool>[];
    Future<String?> Function(bool) answer(String? v) => (wrong) async {
          flags.add(wrong);
          return v;
        };
    expect(await p.next(answer('bad')), 'bad');
    expect(await p.next(answer('good')), 'good');
    expect(flags, [false, true]);
    p.reset();
    expect(await p.next(answer('unused')), 'good');
    expect(flags.length, 2);
    expect(await p.next(answer(null)), isNull);
    expect(flags.last, isTrue);
  });
}
