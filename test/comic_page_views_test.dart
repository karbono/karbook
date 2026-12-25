import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:absorb/services/comic_prefs.dart';
import 'package:absorb/widgets/comic_page_views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<Uint8List> _png(int w, int h) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()), Paint()..color = Colors.red);
  final image = await recorder.endRecording().toImage(w, h);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

void main() {
  // The default test screen is 800 x 600.
  late List<ImageProvider> pages;

  Future<void> load(WidgetTester tester, int count, int w, int h) async {
    await tester.runAsync(() async {
      final bytes = await _png(w, h);
      pages = [for (var i = 0; i < count; i++) MemoryImage(Uint8List.fromList(bytes), scale: 1)];
    });
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.runAsync(() async {
      for (final p in pages) {
        await precacheImage(p, tester.element(find.byType(SizedBox)));
      }
    });
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('the pager turns at every fit, one or two pages', (tester) async {
    await load(tester, 5, 100, 140);
    for (final fit in ComicFit.values) {
      for (final rtl in [false, true]) {
        final controller = PageController();
        var seen = 0;
        await tester.pumpWidget(MaterialApp(
          home: ComicPager(
            key: ValueKey('$fit$rtl'),
            controller: controller,
            spreads: comicSpreads(5, doublePage: true),
            imageFor: (i) => pages[i],
            fit: fit,
            reverse: rtl,
            onPageChanged: (i) => seen = i,
            onTap: (_) {},
            onEdgeSwipe: (_) {},
          ),
        ));
        await settle(tester);
        await tester.fling(find.byType(PageView), Offset(rtl ? 500 : -500, 0), 2000);
        await settle(tester);
        expect(seen, 1, reason: '$fit rtl=$rtl');
        expect(tester.takeException(), isNull);
      }
    }
  });

  testWidgets('a page wider than the screen turns only from its edge', (tester) async {
    await load(tester, 3, 2000, 600);
    final controller = PageController();
    final swipes = <bool>[];
    await tester.pumpWidget(MaterialApp(
      home: ComicPager(
        controller: controller,
        spreads: comicSpreads(3),
        imageFor: (i) => pages[i],
        fit: ComicFit.height,
        onPageChanged: (_) {},
        onTap: (_) {},
        onEdgeSwipe: swipes.add,
      ),
    ));
    await settle(tester);
    await tester.drag(find.byType(PageView), const Offset(-600, 0));
    await settle(tester);
    expect(swipes, isEmpty);
    for (var i = 0; i < 3; i++) {
      await tester.drag(find.byType(PageView), const Offset(-600, 0));
      await settle(tester);
    }
    expect(swipes, contains(true));
    expect(controller.page, 0);
  });

  testWidgets('the strip opens on its page, scrolls, jumps and reaches the end', (tester) async {
    await load(tester, 6, 800, 1000);
    final controller = ComicStripController();
    var page = 2;
    var end = false;
    Widget strip(ComicFit fit) => MaterialApp(
          home: ComicStrip(
            controller: controller,
            itemCount: 6,
            imageFor: (i) => pages[i],
            initialPage: 2,
            fit: fit,
            onPageChanged: (i) => page = i,
            onEndChanged: (e) => end = e,
            onTap: (_) {},
          ),
        );
    await tester.pumpWidget(strip(ComicFit.width));
    await settle(tester);
    expect(page, 2);
    expect(end, isFalse);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1100));
    await settle(tester);
    expect(page, 3);

    // Upwards, past the page it opened on.
    await tester.drag(find.byType(CustomScrollView), const Offset(0, 2300));
    await settle(tester);
    expect(page, lessThan(2));

    controller.jumpTo(4);
    await settle(tester);
    controller.jumpTo(4);
    await settle(tester);
    expect(end, isFalse);

    for (var i = 0; i < 6; i++) {
      controller.scrollBy(1, animate: false);
      await settle(tester);
    }
    expect((page, end), (5, true));

    await tester.pumpWidget(strip(ComicFit.height));
    await settle(tester);
    expect(tester.takeException(), isNull);
  });
}
