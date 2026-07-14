import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders the wheat-sheaf brand mark at one of three sizes:
/// - [BrandLogoSize.appBar] — 24px, used in app bar leading slot
/// - [BrandLogoSize.medium] — 40px, used in section headers
/// - [BrandLogoSize.splash] — 72px, used in splash + onboarding
class BrandLogo extends StatelessWidget {
  const BrandLogo({this.size = BrandLogoSize.medium, super.key});

  final BrandLogoSize size;

  @override
  Widget build(BuildContext context) {
    final px = switch (size) {
      BrandLogoSize.appBar => 24.0,
      BrandLogoSize.medium => 40.0,
      BrandLogoSize.splash => 72.0,
    };
    return SizedBox(
      width: px,
      height: px * (84 / 72),
      child: SvgPicture.asset('assets/illustrations/wheat_sheaf.svg'),
    );
  }
}

enum BrandLogoSize { appBar, medium, splash }
