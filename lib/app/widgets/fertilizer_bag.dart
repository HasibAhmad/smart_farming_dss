import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders `count.ceil()` fertilizer-bag SVGs side-by-side.
///
/// The last bag is faded proportionally when [count] has a fractional
/// remainder, so `count: 2.5` reads visually as two full bags and one
/// half-opacity bag — without arithmetic gymnastics in the consuming widget.
///
/// Example:
/// ```dart
/// FertilizerBag(
///   asset: 'assets/illustrations/fertilizer/urea_bag.svg',
///   count: 2.5,
///   tint: EarthyColors.soilBrown,
/// )
/// ```
class FertilizerBag extends StatelessWidget {
  /// Creates a [FertilizerBag] row.
  ///
  /// [asset] must be a registered SVG asset path.
  /// [count] controls how many bags are shown; the fractional part fades the
  /// last bag between 30 % and 100 % opacity.
  /// [tint] is applied as a [BlendMode.srcIn] colour filter so the SVG
  /// inherits the caller's brand colour.
  /// [bagWidth] defaults to 32 logical pixels per bag.
  const FertilizerBag({
    required this.asset,
    required this.count,
    required this.tint,
    this.bagWidth = 32,
    super.key,
  });

  /// Path to the SVG asset, e.g.
  /// `'assets/illustrations/fertilizer/urea_bag.svg'`.
  final String asset;

  /// Number of bags to represent. The ceiling is rendered; any fractional
  /// part sets the opacity of the final bag.
  final double count;

  /// Colour applied to every bag via [BlendMode.srcIn].
  final Color tint;

  /// Width of each individual bag icon in logical pixels. Defaults to `32`.
  final double bagWidth;

  @override
  Widget build(BuildContext context) {
    final full = count.floor();
    final partial = count - full;

    final bags = <Widget>[
      for (var i = 0; i < full; i++) _bag(opacity: 1),
      if (partial > 0) _bag(opacity: 0.3 + partial * 0.7),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final b in bags)
          Padding(padding: const EdgeInsetsDirectional.only(end: 4), child: b),
      ],
    );
  }

  Widget _bag({required double opacity}) => Opacity(
    opacity: opacity,
    child: SvgPicture.asset(
      asset,
      width: bagWidth,
      colorFilter: ColorFilter.mode(tint, BlendMode.srcIn),
    ),
  );
}
