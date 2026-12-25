import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../services/comic_prefs.dart';
import 'expressive.dart';

const _doubleTapScale = 2.5;

Widget _pageImage(ImageProvider image, BoxFit fit) => Image(
      image: image,
      fit: fit,
      filterQuality: FilterQuality.medium,
      loadingBuilder: (_, child, progress) => progress == null
          ? child
          : const Center(child: AdaptiveSpinner(color: Colors.white54, strokeWidth: 2)),
      errorBuilder: (_, __, ___) =>
          const Center(child: Icon(Icons.broken_image_outlined, color: Colors.white38, size: 48)),
    );

/// Asks for [image]'s size in pixels. One that can't be read answers as a
/// portrait page, so its broken mark still has room.
VoidCallback _sizeOf(ImageProvider image, BuildContext context, ValueChanged<Size> found) {
  final stream = image.resolve(createLocalImageConfiguration(context));
  late final ImageStreamListener listener;
  listener = ImageStreamListener(
    (info, _) {
      final size = Size(info.image.width.toDouble(), info.image.height.toDouble());
      info.dispose();
      found(size);
    },
    onError: (_, __) => found(const Size(1000, 1400)),
  );
  stream.addListener(listener);
  return () => stream.removeListener(listener);
}

/// The paged view: swipe or tap the edges to turn, pinch or double-tap to
/// zoom, drag to pan. Turning is held while two fingers are down, the page is
/// zoomed or it is wider than the screen: otherwise the page swipe claims a
/// pinch whose first finger moves before the second lands, and the page never
/// zooms.
class ComicPager extends StatefulWidget {
  final PageController controller;
  final List<List<int>> spreads;
  final ImageProvider Function(int index) imageFor;
  final bool reverse;
  final ComicFit fit;
  final ValueChanged<int> onPageChanged;
  final GestureTapUpCallback onTap;

  /// A swipe past the side of a page wider than the screen; true is leftwards.
  final ValueChanged<bool> onEdgeSwipe;

  const ComicPager({
    super.key,
    required this.controller,
    required this.spreads,
    required this.imageFor,
    required this.onPageChanged,
    required this.onTap,
    required this.onEdgeSwipe,
    this.fit = ComicFit.page,
    this.reverse = false,
  });

  @override
  State<ComicPager> createState() => _ComicPagerState();
}

class _ComicPagerState extends State<ComicPager> {
  final Set<int> _pointers = {};
  // Spreads that are zoomed or wider than the screen.
  final Set<int> _held = {};
  late int _current = widget.controller.initialPage;

  bool get _holdPage => _held.contains(_current) || _pointers.length > 1;

  @override
  void didUpdateWidget(ComicPager old) {
    super.didUpdateWidget(old);
    // The pages are laid out anew and say again whether they hold.
    if (old.fit != widget.fit || old.reverse != widget.reverse) _held.clear();
  }

  void _track(VoidCallback change) {
    final before = _holdPage;
    change();
    if (_holdPage != before) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (e) => _track(() => _pointers.add(e.pointer)),
      onPointerUp: (e) => _track(() => _pointers.remove(e.pointer)),
      onPointerCancel: (e) => _track(() => _pointers.remove(e.pointer)),
      child: PageView.builder(
        controller: widget.controller,
        reverse: widget.reverse,
        physics: _holdPage ? const NeverScrollableScrollPhysics() : const PageScrollPhysics(),
        onPageChanged: (i) {
          setState(() => _current = i);
          widget.onPageChanged(i);
        },
        itemCount: widget.spreads.length,
        itemBuilder: (_, i) => _Spread(
          key: ValueKey('comic-spread-$i-${widget.fit.name}-${widget.reverse}'),
          images: [for (final p in widget.spreads[i]) widget.imageFor(p)],
          rtl: widget.reverse,
          fit: widget.fit,
          active: i == _current,
          onTap: widget.onTap,
          onEdgeSwipe: widget.onEdgeSwipe,
          onHoldChanged: (hold) {
            if (mounted) _track(() => hold ? _held.add(i) : _held.remove(i));
          },
        ),
      ),
    );
  }
}

/// One page, or two side by side, at the chosen fit. Zoom and pan go back to
/// the start of the page when it is swiped away.
class _Spread extends StatefulWidget {
  final List<ImageProvider> images;
  final bool rtl;
  final ComicFit fit;
  final bool active;
  final GestureTapUpCallback onTap;
  final ValueChanged<bool> onEdgeSwipe;
  final ValueChanged<bool> onHoldChanged;

  const _Spread({
    super.key,
    required this.images,
    required this.rtl,
    required this.fit,
    required this.active,
    required this.onTap,
    required this.onEdgeSwipe,
    required this.onHoldChanged,
  });

  @override
  State<_Spread> createState() => _SpreadState();
}

class _SpreadState extends State<_Spread> with SingleTickerProviderStateMixin {
  final _transform = TransformationController();
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  )..addListener(() {
      final a = _animation;
      if (a != null) _transform.value = a.value;
    });
  Animation<Matrix4>? _animation;
  Offset? _doubleTapAt;

  // A single page fit to the screen needs no measuring.
  late final bool _plain = widget.fit == ComicFit.page && widget.images.length == 1;
  late final List<Size?> _sizes = List.filled(widget.images.length, null);
  final List<VoidCallback> _unlisten = [];
  bool _listening = false;

  // The drawn width and the screen's, once laid out.
  double _width = 0, _view = 0;
  double? _placedFor;
  bool? _hold;
  Offset _swiped = Offset.zero;
  bool _fromLeftEdge = false, _fromRightEdge = false;

  double get _scale => _transform.value.getMaxScaleOnAxis();
  bool get _isZoomed => _scale > 1.01;
  bool get _overflows => _width > _view + 1;

  // Where a page starts: its right side when a wide one reads right to left.
  Matrix4 get _home => Matrix4.translationValues(widget.rtl && _overflows ? _view - _width : 0, 0, 0);

  @override
  void initState() {
    super.initState();
    // A page built again starts unzoomed, whatever was last said of its place.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _reportHold();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_listening || _plain) return;
    _listening = true;
    for (var i = 0; i < widget.images.length; i++) {
      _unlisten.add(_sizeOf(widget.images[i], context, (size) {
        if (mounted && _sizes[i] != size) setState(() => _sizes[i] = size);
      }));
    }
  }

  @override
  void didUpdateWidget(covariant _Spread oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active && !widget.active) {
      _anim.stop();
      _transform.value = _home;
      _reportHold();
    }
  }

  @override
  void dispose() {
    for (final stop in _unlisten) {
      stop();
    }
    _anim.dispose();
    _transform.dispose();
    super.dispose();
  }

  void _reportHold({bool? zoomed}) {
    final hold = (zoomed ?? _isZoomed) || _overflows;
    if (hold == _hold) return;
    _hold = hold;
    widget.onHoldChanged(hold);
  }

  void _animateTo(Matrix4 target) {
    _animation = Matrix4Tween(begin: _transform.value, end: target)
        .animate(CurvedAnimation(parent: _anim, curve: Curves.easeOut));
    _anim.forward(from: 0);
  }

  void _onDoubleTap() {
    if (_isZoomed) {
      _animateTo(_home);
      _reportHold(zoomed: false);
      return;
    }
    final size = context.size ?? Size.zero;
    final at = _doubleTapAt ?? Offset(size.width / 2, size.height / 2);
    _animateTo(Matrix4.identity()
      ..translate(-at.dx * (_doubleTapScale - 1), -at.dy * (_doubleTapScale - 1))
      ..scale(_doubleTapScale)
      ..multiply(_transform.value));
    _reportHold(zoomed: true);
  }

  Widget _sized(BoxConstraints box) {
    if (_sizes.contains(null)) {
      return SizedBox(
        width: box.maxWidth,
        height: box.maxHeight,
        child: const Center(child: AdaptiveSpinner(color: Colors.white54, strokeWidth: 2)),
      );
    }
    // Both pages to the height of the taller one, then the whole to the fit.
    final tall = _sizes.map((s) => s!.height).reduce(math.max);
    final widths = [for (final s in _sizes) s!.width * tall / s.height];
    final wide = widths.reduce((a, b) => a + b);
    final scale = switch (widget.fit) {
      ComicFit.page => math.min(box.maxWidth / wide, box.maxHeight / tall),
      ComicFit.width => box.maxWidth / wide,
      ComicFit.height => box.maxHeight / tall,
      ComicFit.original => 1.0,
    };
    _width = wide * scale;
    _view = box.maxWidth;
    if (_placedFor != _view) {
      _placedFor = _view;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _transform.value = _home;
        _reportHold();
      });
    }
    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: box.maxWidth, minHeight: box.maxHeight),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: widget.rtl ? TextDirection.rtl : TextDirection.ltr,
          children: [
            for (var i = 0; i < widget.images.length; i++)
              SizedBox(width: widths[i] * scale, height: tall * scale, child: _pageImage(widget.images[i], BoxFit.fill)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: widget.onTap,
      onDoubleTapDown: (d) => _doubleTapAt = d.localPosition,
      onDoubleTap: _onDoubleTap,
      child: LayoutBuilder(
        builder: (_, box) => InteractiveViewer(
          transformationController: _transform,
          constrained: _plain,
          minScale: 1,
          maxScale: 5,
          onInteractionStart: (_) {
            final x = _transform.value.getTranslation().x;
            _swiped = Offset.zero;
            _fromLeftEdge = x >= -1;
            _fromRightEdge = x <= _view - _width * _scale + 1;
          },
          onInteractionUpdate: (d) => _swiped += d.pointerCount == 1 ? d.focalPointDelta : Offset.zero,
          onInteractionEnd: (_) {
            _reportHold();
            if (_isZoomed || !_overflows || _swiped.dx.abs() < 60 || _swiped.dx.abs() < _swiped.dy.abs()) return;
            if (_swiped.dx < 0 ? _fromRightEdge : _fromLeftEdge) widget.onEdgeSwipe(_swiped.dx < 0);
          },
          child: _plain ? SizedBox.expand(child: _pageImage(widget.images.single, BoxFit.contain)) : _sized(box),
        ),
      ),
    );
  }
}

/// Moves a [ComicStrip] from outside.
class ComicStripController {
  _ComicStripState? _strip;
  void jumpTo(int page) => _strip?._jumpTo(page);

  /// Most of a screen on (1) or back (-1).
  void scrollBy(int direction, {bool animate = true}) => _strip?._scrollBy(direction, animate);
}

/// Every page in one vertical strip. The list is anchored on a page, growing
/// both ways from it, so pages above that load late don't push the one being
/// read.
class ComicStrip extends StatefulWidget {
  final ComicStripController controller;
  final int itemCount;
  final ImageProvider Function(int index) imageFor;
  final int initialPage;
  final ComicFit fit;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<bool> onEndChanged;
  final GestureTapUpCallback onTap;

  const ComicStrip({
    super.key,
    required this.controller,
    required this.itemCount,
    required this.imageFor,
    required this.initialPage,
    required this.fit,
    required this.onPageChanged,
    required this.onEndChanged,
    required this.onTap,
  });

  @override
  State<ComicStrip> createState() => _ComicStripState();
}

class _ComicStripState extends State<ComicStrip> {
  late int _anchor = widget.initialPage.clamp(0, widget.itemCount - 1);
  late int _current = _anchor;
  ScrollController _scroll = ScrollController();
  final _zoom = TransformationController();
  // The pages built now, and every size seen, so one built again keeps its room.
  final Map<int, BuildContext> _built = {};
  final Map<int, Size> _sizes = {};
  final Set<int> _pointers = {};
  bool _zoomed = false;
  bool _atEnd = false;
  int _jumps = 0;
  double? _viewWidth;
  Offset? _doubleTapAt;

  bool get _hold => _zoomed || _pointers.length > 1;

  @override
  void initState() {
    super.initState();
    widget.controller._strip = this;
    _lookAfterFrame();
  }

  @override
  void didUpdateWidget(ComicStrip old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) widget.controller._strip = this;
    // Every page changes height, so hold on to the one being read.
    if (old.fit != widget.fit) _reanchor();
  }

  void _reanchor() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _jumpTo(_current);
      });

  @override
  void dispose() {
    if (widget.controller._strip == this) widget.controller._strip = null;
    _scroll.dispose();
    _zoom.dispose();
    super.dispose();
  }

  bool _looking = false;

  // A scroll is told before the pages have moved, so look once they have.
  void _lookAfterFrame() {
    if (_looking) return;
    _looking = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _looking = false;
      if (mounted) _look();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  void _jumpTo(int page) {
    final old = _scroll;
    final wasAtEnd = _atEnd;
    setState(() {
      _anchor = _current = page.clamp(0, widget.itemCount - 1);
      _jumps++;
      _scroll = ScrollController();
      _zoom.value = Matrix4.identity();
      _zoomed = false;
      _atEnd = false;
    });
    // _look only reports a change, so leaving the end is said here.
    if (wasAtEnd) widget.onEndChanged(false);
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
    _lookAfterFrame();
  }

  void _scrollBy(int direction, bool animate) {
    if (!_scroll.hasClients) return;
    final p = _scroll.position;
    final target = (p.pixels + direction * p.viewportDimension * 0.85 / _zoom.value.getMaxScaleOnAxis())
        .clamp(p.minScrollExtent, p.maxScrollExtent);
    if (animate) {
      _scroll.animateTo(target, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
    } else {
      _scroll.jumpTo(target);
    }
  }

  /// Which page is at the top of the screen (the place a jump back to it
  /// shows), and whether the last one's bottom is on it.
  void _look() {
    final view = context.findRenderObject() as RenderBox?;
    if (view == null || !view.hasSize) return;
    final height = view.size.height;
    final line = math.min(80.0, height * 0.1);
    int? top;
    var end = false;
    for (final e in _built.entries) {
      final box = e.value.findRenderObject() as RenderBox?;
      if (box == null || !box.attached || !box.hasSize) continue;
      final bottom = box.localToGlobal(Offset.zero, ancestor: view).dy + box.size.height;
      if (bottom > line && (top == null || e.key < top)) top = e.key;
      // Only a measured page counts: a placeholder's bottom means nothing.
      if (e.key == widget.itemCount - 1 && _sizes.containsKey(e.key) && bottom <= height + 2) end = true;
    }
    final page = end ? widget.itemCount - 1 : top;
    if (page != null && page != _current) {
      _current = page;
      widget.onPageChanged(page);
    }
    if (end != _atEnd) {
      _atEnd = end;
      widget.onEndChanged(end);
    }
  }

  void _track(VoidCallback change) {
    final before = _hold;
    change();
    if (_hold != before) setState(() {});
  }

  void _setZoomed(bool zoomed) {
    if (zoomed != _zoomed) setState(() => _zoomed = zoomed);
  }

  void _onDoubleTap() {
    if (_zoomed) {
      _zoom.value = Matrix4.identity();
      _setZoomed(false);
      return;
    }
    final at = _doubleTapAt ?? Offset.zero;
    _zoom.value = Matrix4.identity()
      ..translate(-at.dx * (_doubleTapScale - 1), -at.dy * (_doubleTapScale - 1))
      ..scale(_doubleTapScale);
    _setZoomed(true);
  }

  /// Zoomed, the finger pans the screenful; past its top or bottom it goes on
  /// scrolling the strip.
  void _onPan(ScaleUpdateDetails d) {
    if (!_zoomed || d.pointerCount != 1 || !_scroll.hasClients) return;
    final scale = _zoom.value.getMaxScaleOnAxis();
    final y = _zoom.value.getTranslation().y;
    final p = _scroll.position;
    final dy = d.focalPointDelta.dy;
    if ((dy > 0 && y >= -1) || (dy < 0 && y <= -p.viewportDimension * (scale - 1) + 1)) {
      _scroll.jumpTo((p.pixels - dy / scale).clamp(p.minScrollExtent, p.maxScrollExtent));
    }
  }

  Widget _page(int index, BoxConstraints view) => _StripPage(
        key: ValueKey('comic-strip-$index'),
        index: index,
        image: widget.imageFor(index),
        known: _sizes[index],
        fit: widget.fit,
        view: view.biggest,
        built: _built,
        measured: (size) {
          _sizes[index] = size;
          _lookAfterFrame();
        },
      );

  @override
  Widget build(BuildContext context) {
    const center = ValueKey('comic-strip-center');
    return Listener(
      onPointerDown: (e) => _track(() => _pointers.add(e.pointer)),
      onPointerUp: (e) => _track(() => _pointers.remove(e.pointer)),
      onPointerCancel: (e) => _track(() => _pointers.remove(e.pointer)),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: widget.onTap,
        onDoubleTapDown: (d) => _doubleTapAt = d.localPosition,
        onDoubleTap: _onDoubleTap,
        child: LayoutBuilder(builder: (_, view) {
          if (_viewWidth != null && _viewWidth != view.maxWidth) _reanchor();
          _viewWidth = view.maxWidth;
          return InteractiveViewer(
            transformationController: _zoom,
            minScale: 1,
            maxScale: 5,
            panEnabled: _zoomed,
            onInteractionUpdate: _onPan,
            onInteractionEnd: (_) => _setZoomed(_zoom.value.getMaxScaleOnAxis() > 1.01),
            child: NotificationListener<ScrollNotification>(
              onNotification: (_) {
                _lookAfterFrame();
                return false;
              },
              child: CustomScrollView(
                key: ValueKey('comic-strip-$_anchor-$_jumps'),
                controller: _scroll,
                center: center,
                physics: _hold ? const NeverScrollableScrollPhysics() : const ClampingScrollPhysics(),
                slivers: [
                  SliverList.builder(
                    itemCount: _anchor,
                    itemBuilder: (_, i) => _page(_anchor - 1 - i, view),
                  ),
                  SliverList.builder(
                    key: center,
                    itemCount: widget.itemCount - _anchor,
                    itemBuilder: (_, i) => _page(_anchor + i, view),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _StripPage extends StatefulWidget {
  final int index;
  final ImageProvider image;
  final Size? known;
  final ComicFit fit;
  final Size view;
  final Map<int, BuildContext> built;
  final ValueChanged<Size> measured;

  const _StripPage({
    super.key,
    required this.index,
    required this.image,
    required this.known,
    required this.fit,
    required this.view,
    required this.built,
    required this.measured,
  });

  @override
  State<_StripPage> createState() => _StripPageState();
}

class _StripPageState extends State<_StripPage> {
  late Size? _size = widget.known;
  VoidCallback? _unlisten;

  @override
  void initState() {
    super.initState();
    widget.built[widget.index] = context;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_size != null || _unlisten != null) return;
    _unlisten = _sizeOf(widget.image, context, (size) {
      if (!mounted || _size == size) return;
      // A picture already in memory answers in the middle of this build.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() => _size = size);
        widget.measured(size);
      });
      WidgetsBinding.instance.scheduleFrame();
    });
  }

  @override
  void dispose() {
    _unlisten?.call();
    if (widget.built[widget.index] == context) widget.built.remove(widget.index);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final view = widget.view;
    final size = _size;
    final aspect = size == null || size.height <= 0 ? 0.7 : size.width / size.height;
    final width = switch (widget.fit) {
      ComicFit.page || ComicFit.width => view.width,
      ComicFit.height => math.min(view.width, view.height * aspect),
      ComicFit.original => math.min(view.width, size?.width ?? view.width),
    };
    return Center(
      child: SizedBox(width: width, height: width / aspect, child: _pageImage(widget.image, BoxFit.contain)),
    );
  }
}
