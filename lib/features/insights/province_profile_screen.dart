// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/yearly_sowing_windows.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/dss/suitability_engine.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/features/insights/yearly_sowing_windows_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Aggregated profile for one province: top crops by area + yield comparisons
/// + suitability tier counts. Useful for extension officers.
class ProvinceProfileData {
  const ProvinceProfileData({
    required this.province,
    required this.stats,
    required this.tierCounts,
  });
  final Province province;
  final List<ProductionStat> stats;
  final Map<SuitabilityTier, int> tierCounts;
}

final provinceProfileProvider = FutureProvider.family<ProvinceProfileData, int>(
  (ref, id) async {
    final provinceRepo = ref.watch(provinceRepositoryProvider);
    final prodRepo = ref.watch(productionRepositoryProvider);

    final province = await provinceRepo.getById(id);
    if (province == null) {
      throw StateError('Province not found: $id');
    }
    final stats = await prodRepo.forProvince(id);
    stats.sort((a, b) => (b.areaHa ?? 0).compareTo(a.areaHa ?? 0));

    // Build national-yield lookup so the suitability engine can apply the
    // top-quartile yield gate.
    final nationalForCrops = <int, double>{};
    for (final s in stats) {
      final nat = await prodRepo.nationalTotalForCrop(s.cropId);
      if (nat?.yieldTPerHa != null) {
        nationalForCrops[s.cropId] = nat!.yieldTPerHa!;
      }
    }
    final result = SuitabilityEngine.rankProvince(
      provinceProductionStats: stats,
      nationalYields: nationalForCrops,
    );
    final tierCounts = <SuitabilityTier, int>{};
    for (final t in SuitabilityTier.values) {
      tierCounts[t] = 0;
    }
    for (final r in result.rankings) {
      tierCounts[r.tier] = (tierCounts[r.tier] ?? 0) + 1;
    }

    return ProvinceProfileData(
      province: province,
      stats: stats,
      tierCounts: tierCounts,
    );
  },
);

class ProvinceProfileScreen extends ConsumerWidget {
  const ProvinceProfileScreen({required this.provinceId, super.key});
  final int provinceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final dataAsync = ref.watch(provinceProfileProvider(provinceId));

    return Scaffold(
      appBar: AppBar(
        title: dataAsync.maybeWhen(
          data: (d) => Text(_provinceName(d.province, code) ?? l10n.insights),
          orElse: () => Text(l10n.insights),
        ),
      ),
      body: dataAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (d) => ListView(
          key: const Key('provinceProfile.list'),
          padding: const EdgeInsetsDirectional.all(16),
          children: [
            EarthyCard(
              padding: const EdgeInsetsDirectional.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.insightsProvinceTierSummary,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  _TierLine(
                    label: l10n.bestTierExcellent,
                    count: d.tierCounts[SuitabilityTier.excellent] ?? 0,
                  ),
                  _TierLine(
                    label: l10n.bestTierGood,
                    count: d.tierCounts[SuitabilityTier.good] ?? 0,
                  ),
                  _TierLine(
                    label: l10n.bestTierPossible,
                    count: d.tierCounts[SuitabilityTier.possible] ?? 0,
                  ),
                  _TierLine(
                    label: l10n.bestTierNotRecommended,
                    count: d.tierCounts[SuitabilityTier.notRecommended] ?? 0,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.insightsProvinceTopCrops,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final s in d.stats.take(15)) _CropStatRow(stat: s, code: code),
            _SowingWindowsSection(provinceId: provinceId),
          ],
        ),
      ),
    );
  }
}

class _TierLine extends StatelessWidget {
  const _TierLine({required this.label, required this.count});
  final String label;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text('$count', style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}

class _CropStatRow extends ConsumerWidget {
  const _CropStatRow({required this.stat, required this.code});
  final ProductionStat stat;
  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final cropAsync = ref.watch(cropRepositoryProvider).getById(stat.cropId);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 6),
      child: EarthyCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          title: FutureBuilder<Crop?>(
            future: cropAsync,
            builder: (_, snap) => Text(
              snap.data == null ? '...' : _localizedCropName(snap.data!, code),
            ),
          ),
          subtitle: Text(_subtitle(stat, l10n, code)),
        ),
      ),
    );
  }
}

class _SowingWindowsSection extends ConsumerWidget {
  const _SowingWindowsSection({required this.provinceId});
  final int provinceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final today = ref.watch(todayProvider);
    final calsAsync = ref.watch(provinceCropCalendarsProvider(provinceId));
    return calsAsync.maybeWhen(
      data: (rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsetsDirectional.only(top: 16),
          child: EarthyCard(
            padding: const EdgeInsetsDirectional.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.insightsSowingWindowsTitle,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    _LegendRow(c: c, l10n: l10n),
                  ],
                ),
                const SizedBox(height: 12),
                YearlySowingWindows(rows: rows, currentMonth: today.month),
              ],
            ),
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.c, required this.l10n});
  final EarthyColors c;
  final AppL10n l10n;

  @override
  Widget build(BuildContext context) {
    Widget dot(Color color, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 9.5)),
      ],
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        dot(c.field, l10n.insightsSowingWindowsLegendSow),
        const SizedBox(width: 10),
        dot(c.wheat, l10n.insightsSowingWindowsLegendHarvest),
      ],
    );
  }
}

String _subtitle(ProductionStat s, AppL10n l10n, String code) {
  final ah = s.areaHa;
  final yt = s.yieldTPerHa;
  final area = ah == null ? '—' : UnitFormatter.number(ah, code);
  final yld = yt == null
      ? '—'
      : UnitFormatter.number(yt, code, fractionDigits: 2);
  return '${l10n.unitHectare}: $area  ·  '
      '${l10n.unitTonsPerHectare}: $yld';
}

String? _provinceName(Province? p, String code) {
  if (p == null) return null;
  switch (code) {
    case 'ps':
      return p.namePashto ?? p.nameDari;
    case 'en':
      return p.nameEnglish ?? p.nameDari;
    default:
      return p.nameDari;
  }
}

String _localizedCropName(Crop c, String code) {
  switch (code) {
    case 'ps':
      return c.canonicalPashto ?? c.canonicalDari;
    case 'en':
      return c.canonicalEnglish ?? c.canonicalDari;
    default:
      return c.canonicalDari;
  }
}
