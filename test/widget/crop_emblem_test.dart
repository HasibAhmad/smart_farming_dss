// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('renders an SVG when the crop has a known emblem', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const CropEmblem(canonicalEnglish: 'Wheat', size: 56)),
    );
    expect(find.byType(CropEmblem), findsOneWidget);
  });

  testWidgets('falls back to a Material icon for unknown crops', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const CropEmblem(canonicalEnglish: 'Rutabaga', size: 56)),
    );
    expect(find.byIcon(Icons.eco), findsOneWidget);
  });

  testWidgets('lookup is case-insensitive', (tester) async {
    await tester.pumpWidget(
      _wrap(const CropEmblem(canonicalEnglish: 'POTATO', size: 56)),
    );
    expect(find.byType(CropEmblem), findsOneWidget);
    expect(find.byIcon(Icons.eco), findsNothing);
  });

  testWidgets('multi-word names match on a whole word', (tester) async {
    await tester.pumpWidget(
      _wrap(const CropEmblem(canonicalEnglish: 'Mung bean', size: 56)),
    );
    expect(find.byType(CropEmblem), findsOneWidget);
    expect(find.byIcon(Icons.eco), findsNothing);
  });

  testWidgets('null canonicalEnglish falls back to icon', (tester) async {
    await tester.pumpWidget(_wrap(const CropEmblem(size: 56)));
    expect(find.byIcon(Icons.eco), findsOneWidget);
  });
}
