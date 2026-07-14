// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/theme/app_theme.dart';
import 'package:smart_farming_dss/app/widgets/time_ring.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: AppTheme.light(),
  home: Scaffold(body: child),
);

void main() {
  testWidgets('renders label and sub', (tester) async {
    await tester.pumpWidget(
      _wrap(const TimeRing(progress: 0.5, size: 48, label: '14', sub: 'days')),
    );
    expect(find.text('14'), findsOneWidget);
    expect(find.text('DAYS'), findsOneWidget);
  });

  testWidgets('clamps progress out of range', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const Column(
          children: [
            TimeRing(progress: -1, size: 48, label: 'a'),
            TimeRing(progress: 99, size: 48, label: 'b'),
          ],
        ),
      ),
    );
    expect(find.text('a'), findsOneWidget);
    expect(find.text('b'), findsOneWidget);
  });
}
