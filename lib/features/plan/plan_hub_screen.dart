// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Landing tab for the four DSS planning tools per CLAUDE.md §4.2.
class PlanHubScreen extends ConsumerWidget {
  const PlanHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;

    final tools = <_ToolEntry>[
      _ToolEntry(
        icon: Icons.science_outlined,
        label: l10n.planTabFertilizer,
        description: _toolDesc(l10n, _ToolKind.fertilizer),
        route: '/plan/fertilizer',
        keyName: 'planHub.fertilizer',
        tint: EarthyCardTint.field,
        iconBg: c.fieldTint,
        iconFg: c.fieldDeep,
      ),
      _ToolEntry(
        icon: Icons.swap_calls,
        label: l10n.planTabRotation,
        description: _toolDesc(l10n, _ToolKind.rotation),
        route: '/plan/rotation',
        keyName: 'planHub.rotation',
        tint: EarthyCardTint.clay,
        iconBg: c.clayTint,
        iconFg: c.clayDeep,
      ),
      _ToolEntry(
        icon: Icons.eco_outlined,
        label: l10n.planTabPlantNow,
        description: _toolDesc(l10n, _ToolKind.plantNow),
        route: '/plan/now',
        keyName: 'planHub.now',
        tint: EarthyCardTint.wheat,
        iconBg: c.wheatTint,
        iconFg: const Color(0xFF6B4920),
      ),
      _ToolEntry(
        icon: Icons.map_outlined,
        label: l10n.planTabBestForProvince,
        description: _toolDesc(l10n, _ToolKind.bestProvince),
        route: '/plan/best',
        keyName: 'planHub.best',
        tint: EarthyCardTint.sky,
        iconBg: c.skyTint,
        iconFg: const Color(0xFF2C4A66),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.planHubTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 16),
        children: [
          for (final t in tools) ...[
            _ToolTile(entry: t),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  String _toolDesc(AppL10n l10n, _ToolKind k) => switch (k) {
    _ToolKind.fertilizer => l10n.planHubFertilizerDesc,
    _ToolKind.rotation => l10n.planHubRotationDesc,
    _ToolKind.plantNow => l10n.planHubPlantNowDesc,
    _ToolKind.bestProvince => l10n.planHubBestForProvinceDesc,
  };
}

enum _ToolKind { fertilizer, rotation, plantNow, bestProvince }

class _ToolEntry {
  const _ToolEntry({
    required this.icon,
    required this.label,
    required this.description,
    required this.route,
    required this.keyName,
    required this.tint,
    required this.iconBg,
    required this.iconFg,
  });
  final IconData icon;
  final String label;
  final String description;
  final String route;
  final String keyName;
  final EarthyCardTint tint;
  final Color iconBg;
  final Color iconFg;
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({required this.entry});
  final _ToolEntry entry;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: Key(entry.keyName),
        borderRadius: BorderRadius.circular(20),
        onTap: () => GoRouter.of(context).go(entry.route),
        child: EarthyCard(
          tint: entry.tint,
          padding: const EdgeInsetsDirectional.all(14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: entry.iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Icon(entry.icon, color: entry.iconFg, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.label,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      entry.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: c.inkMute,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward, color: c.inkMute, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
