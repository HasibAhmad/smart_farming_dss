import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

/// Paper-textured card primitive used across feature screens.
///
/// Shape and outline come from the global [CardTheme]; this widget adds
/// a tactile padding default and an optional [tint] accent that lights
/// up the start edge with a 3px coloured strip (used to denote primary
/// vs warning vs informational content).
class EarthyCard extends StatelessWidget {
  const EarthyCard({
    required this.child,
    this.padding = const EdgeInsetsDirectional.all(18),
    this.tint,
    super.key,
  });

  /// Optional start-edge accent. One of `field`, `clay`, `wheat`, `sky`,
  /// `soil`, or null for the neutral paper card.
  final EarthyCardTint? tint;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final earthy = context.earthy;
    final tintColor = switch (tint) {
      EarthyCardTint.field => earthy.field,
      EarthyCardTint.clay => earthy.clay,
      EarthyCardTint.wheat => earthy.wheat,
      EarthyCardTint.sky => earthy.sky,
      EarthyCardTint.soil => earthy.soil,
      null => null,
    };
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (tintColor != null)
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              child: Container(width: 3, color: tintColor),
            ),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

enum EarthyCardTint { field, clay, wheat, sky, soil }
