import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Stylized layered horizon (mountains + sun + field rows + lone tree)
/// — used as the background of the splash and onboarding pages.
///
/// The SVG has an intrinsic `viewBox="0 0 360 200"` and stretches
/// to fill the layout via [BoxFit.fill]. Provide the [height] you want
/// rendered; width is unconstrained (use inside a constrained parent).
class FieldHorizon extends StatelessWidget {
  const FieldHorizon({this.height = 200, super.key});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: SvgPicture.asset(
        'assets/illustrations/field_horizon.svg',
        fit: BoxFit.fill,
      ),
    );
  }
}
