import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';

/// 2-column visual soil-class picker shared by the fertilizer planner
/// (Plan tab) and the Add/Edit Farm form. Each chip pairs a colored
/// FAO-class icon with the localized soil name.
class SoilPickerGrid extends StatelessWidget {
  const SoilPickerGrid({
    required this.soils,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final List<SoilType> soils;
  final int? value;
  final ValueChanged<int?> onChanged;

  static const _iconBg = <String, Color>{
    'sandy': Color(0xFFEED9B0),
    'loamy': Color(0xFFD7BE9C),
    'clay': Color(0xFFC79877),
    'silty': Color(0xFFBFCBD4),
  };
  static const _iconFg = <String, Color>{
    'sandy': Color(0xFF8B6A2E),
    'loamy': Color(0xFF6B4920),
    'clay': Color(0xFF5A3416),
    'silty': Color(0xFF40576B),
  };
  static const _iconData = <String, IconData>{
    'sandy': Icons.grain,
    'loamy': Icons.spa_outlined,
    'clay': Icons.layers_outlined,
    'silty': Icons.water_drop_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final code = Localizations.localeOf(context).languageCode;
    String name(SoilType s) {
      switch (code) {
        case 'ps':
          return s.namePashto ?? s.nameDari;
        case 'en':
          return s.nameEnglish ?? s.nameDari;
        default:
          return s.nameDari;
      }
    }

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 2.4,
      children: [
        for (final s in soils)
          SoilPickerChip(
            key: Key('soilPicker.chip.${s.id}'),
            selected: s.id == value,
            label: name(s),
            iconBg: _iconBg[(s.nameEnglish ?? '').toLowerCase()] ?? c.soilTint,
            iconFg: _iconFg[(s.nameEnglish ?? '').toLowerCase()] ?? c.soil,
            icon:
                _iconData[(s.nameEnglish ?? '').toLowerCase()] ?? Icons.terrain,
            onTap: () => onChanged(s.id),
          ),
      ],
    );
  }
}

class SoilPickerChip extends StatelessWidget {
  const SoilPickerChip({
    required this.selected,
    required this.label,
    required this.iconBg,
    required this.iconFg,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final bool selected;
  final String label;
  final Color iconBg;
  final Color iconFg;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: selected ? c.fieldTint : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? c.field : c.paperLine,
            width: 1.5,
          ),
        ),
        padding: const EdgeInsetsDirectional.all(10),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Icon(icon, color: iconFg, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
