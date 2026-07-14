import 'package:flutter/material.dart';

/// Wraps [child] with the paper-grain PNG layered over the scaffold
/// paper background. The grain is a small 220x220 tile and is repeated
/// across the viewport for consistent texture at any size.
///
/// Phase B note: replaced the original `paper_grain.svg` with a
/// pre-baked PNG because `flutter_svg` does not render SVG
/// `<feTurbulence/>` filters.
class PaperBackground extends StatelessWidget {
  const PaperBackground({required this.child, this.opacity = 0.35, super.key});

  final Widget child;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final paper = theme.scaffoldBackgroundColor;
    return DecoratedBox(
      decoration: BoxDecoration(color: paper),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: opacity,
            child: Image.asset(
              'assets/illustrations/paper_grain.png',
              repeat: ImageRepeat.repeat,
              fit: BoxFit.none,
            ),
          ),
          child,
        ],
      ),
    );
  }
}
