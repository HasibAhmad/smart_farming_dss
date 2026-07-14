import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders the crop's emblem SVG when one ships in
/// `assets/illustrations/crops/`, otherwise a Material `eco` icon
/// in field-green as a generic fallback. Lookup is by lowercased
/// `canonicalEnglish` matching the asset filename.
class CropEmblem extends StatelessWidget {
  const CropEmblem({this.canonicalEnglish, this.size = 56, super.key});

  /// Canonical English crop name (e.g., "Wheat", "Mung bean").
  /// Multi-word names are matched on whole words so "Mung bean"
  /// resolves to `mung.svg` and "Sweet potato" → `potato.svg`.
  final String? canonicalEnglish;

  final double size;

  static const _knownAssets = {
    'wheat',
    'barley',
    'rice',
    'maize',
    'cotton',
    'tomato',
    'apple',
    'pomegranate',
    'grape',
    'potato',
    'onion',
    'soybean',
    'mung',
    'sesame',
    'cumin',
    'saffron',
    'almond',
    'alfalfa',
    'sugarcane',
    'asafoetida',
  };

  String? _resolveAssetKey() {
    final n = canonicalEnglish?.toLowerCase().trim();
    if (n == null || n.isEmpty) return null;
    if (_knownAssets.contains(n)) return n;
    // Match on whole words inside multi-word names.
    for (final word in n.split(RegExp(r'\s+'))) {
      if (_knownAssets.contains(word)) return word;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final key = _resolveAssetKey();
    if (key == null) {
      return Icon(
        Icons.eco,
        size: size * 0.7,
        color: Theme.of(context).colorScheme.primary,
      );
    }
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.asset('assets/illustrations/crops/$key.svg'),
    );
  }
}
