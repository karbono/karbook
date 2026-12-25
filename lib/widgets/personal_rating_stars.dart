import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../utils/haptics.dart';

/// Which rating a tap at [dx] of a row of five stars [width] wide gives, in
/// halves from 0.5 to 5.
double ratingAt(double dx, double width) {
  if (width <= 0) return 0.5;
  return ((dx / width * 10).ceil().clamp(1, 10)) / 2;
}

/// Five stars the user taps, the left half of one for a half. Tapping the
/// current rating again, or the cross, removes it.
class PersonalRatingStars extends StatelessWidget {
  final double? rating;
  final Color color;

  /// Null while a change is being saved.
  final ValueChanged<double?>? onChanged;

  const PersonalRatingStars({super.key, required this.rating, required this.color, required this.onChanged});

  static const _star = 34.0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final value = rating ?? 0;
    final change = onChanged;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    void set(double? v) {
      Haptics.medium();
      change!(v);
    }

    return Row(mainAxisSize: MainAxisSize.min, children: [
      Semantics(
        label: l.libxMyRating,
        value: rating == null ? l.libxNotRated : l.libxStars('$value'),
        increasedValue: l.libxStars('${(value + 0.5).clamp(0.5, 5)}'),
        decreasedValue: l.libxStars('${(value - 0.5).clamp(0.5, 5)}'),
        onIncrease: change == null || value >= 5 ? null : () => set(value + 0.5),
        onDecrease: change == null || value <= 0.5 ? null : () => set(value - 0.5),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: change == null
              ? null
              : (d) {
                  const width = _star * 5;
                  final dx = rtl ? width - d.localPosition.dx : d.localPosition.dx;
                  final tapped = ratingAt(dx, width);
                  set(tapped == rating ? null : tapped);
                },
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            for (var i = 1; i <= 5; i++)
              SizedBox(
                width: _star,
                height: 40,
                child: Icon(
                  value >= i
                      ? Icons.star_rounded
                      : value >= i - 0.5
                          ? Icons.star_half_rounded
                          : Icons.star_outline_rounded,
                  size: 30,
                  color: value >= i - 0.5 ? color : cs.onSurfaceVariant,
                ),
              ),
          ]),
        ),
      ),
      if (rating != null)
        IconButton(
          tooltip: l.libxRatingClear,
          visualDensity: VisualDensity.compact,
          icon: Icon(Icons.close_rounded, size: 18, color: cs.onSurfaceVariant),
          onPressed: change == null ? null : () => set(null),
        ),
    ]);
  }
}
