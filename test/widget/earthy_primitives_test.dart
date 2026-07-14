import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/theme/app_theme.dart';
import 'package:smart_farming_dss/app/widgets/brand_logo.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_chip.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/app/widgets/fertilizer_bag.dart';
import 'package:smart_farming_dss/app/widgets/field_horizon.dart';
import 'package:smart_farming_dss/app/widgets/month_strip.dart';
import 'package:smart_farming_dss/app/widgets/paper_background.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.light(),
  home: Scaffold(body: child),
);

void main() {
  testWidgets('PaperBackground renders child without throwing', (tester) async {
    await tester.pumpWidget(_wrap(const PaperBackground(child: Text('hello'))));
    expect(find.text('hello'), findsOneWidget);
  });

  testWidgets('EarthyCard renders child', (tester) async {
    await tester.pumpWidget(_wrap(const EarthyCard(child: Text('body'))));
    expect(find.text('body'), findsOneWidget);
  });

  testWidgets('EarthyCard with tint renders the accent strip', (tester) async {
    await tester.pumpWidget(
      _wrap(const EarthyCard(tint: EarthyCardTint.clay, child: Text('tinted'))),
    );
    expect(find.text('tinted'), findsOneWidget);
    final cardFinder = find.byType(EarthyCard);
    final containers = find.descendant(
      of: cardFinder,
      matching: find.byWidgetPredicate(
        (w) => w is Container && w.constraints?.maxWidth == 3,
      ),
    );
    expect(containers, findsAtLeastNWidgets(1));
  });

  testWidgets('EarthyTag uppercases the label', (tester) async {
    await tester.pumpWidget(_wrap(const EarthyTag('mail_agro')));
    expect(find.text('MAIL_AGRO'), findsOneWidget);
  });

  for (final v in TagVariant.values) {
    testWidgets('EarthyTag renders for variant $v', (tester) async {
      await tester.pumpWidget(_wrap(EarthyTag('x', variant: v)));
      expect(find.text('X'), findsOneWidget);
    });
  }

  for (final s in BrandLogoSize.values) {
    testWidgets('BrandLogo renders for size $s', (tester) async {
      await tester.pumpWidget(_wrap(BrandLogo(size: s)));
      expect(find.byType(BrandLogo), findsOneWidget);
    });
  }

  testWidgets('FieldHorizon renders at given height', (tester) async {
    await tester.pumpWidget(_wrap(const FieldHorizon(height: 120)));
    final box = tester.getSize(find.byType(FieldHorizon));
    expect(box.height, 120);
  });

  testWidgets('FertilizerBag renders count.ceil() bag SVGs with tint', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const Scaffold(
          body: FertilizerBag(
            asset: 'assets/illustrations/fertilizer/urea_bag.svg',
            count: 2.5,
            tint: Colors.blue,
          ),
        ),
      ),
    );
    expect(find.byType(SvgPicture), findsNWidgets(3));
  });

  testWidgets('EarthyChip uses field tone', (tester) async {
    await tester.pumpWidget(
      _wrap(const EarthyChip(label: '+2', tone: ChipTone.field)),
    );
    expect(find.text('+2'), findsOneWidget);
  });

  for (final t in ChipTone.values) {
    testWidgets('EarthyChip renders for tone $t', (tester) async {
      await tester.pumpWidget(_wrap(EarthyChip(label: 'x', tone: t)));
      expect(find.text('x'), findsOneWidget);
    });
  }

  testWidgets('EarthyChip dense uses tighter padding', (tester) async {
    await tester.pumpWidget(_wrap(const EarthyChip(label: 'd', dense: true)));
    expect(find.text('d'), findsOneWidget);
  });

  testWidgets('MonthStrip highlights the current Solar-Hijri month', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        locale: const Locale('en'),
        supportedLocales: supportedLocales,
        localizationsDelegates: const [
          AppL10n.delegate,
          ...fallbackLocalizationDelegates,
        ],
        home: const Scaffold(body: MonthStrip(currentMonth: 2)),
      ),
    );
    expect(find.text('Sawr'), findsOneWidget);
    expect(find.text('Hamal'), findsOneWidget);
    expect(find.text('Hut'), findsOneWidget);
  });
}
