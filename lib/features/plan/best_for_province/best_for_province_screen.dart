// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_chip.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/features/plan/best_for_province/best_for_province_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

final _allProvincesProvider = FutureProvider<List<Province>>(
  (ref) => ref.watch(provinceRepositoryProvider).getAll(),
);

class BestForProvinceScreen extends ConsumerWidget {
  const BestForProvinceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final selectedProvinceId = ref.watch(bestForProvinceSelectedProvider);
    final provincesAsync = ref.watch(_allProvincesProvider);
    final rankingsAsync = ref.watch(bestForProvinceRankingsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bestForProvinceTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          provincesAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (provinces) => _ProvincePicker(
              provinces: provinces,
              value: selectedProvinceId,
              onChanged: (id) =>
                  ref.read(bestForProvinceSelectedProvider.notifier).state = id,
            ),
          ),
          const SizedBox(height: 16),
          if (selectedProvinceId == null)
            Padding(
              padding: const EdgeInsetsDirectional.all(16),
              child: Text(l10n.bestForProvinceEmpty),
            )
          else
            rankingsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('$e'),
              data: (rankings) {
                if (rankings.isEmpty) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.all(16),
                    child: Text(l10n.bestForProvinceEmpty),
                  );
                }
                return _GroupedRankings(rankings: rankings);
              },
            ),
        ],
      ),
    );
  }
}

/// Renders rankings grouped under tier headers (Phase 17D).
class _GroupedRankings extends StatelessWidget {
  const _GroupedRankings({required this.rankings});
  final List<BestForProvinceRow> rankings;

  static const _order = [
    SuitabilityTier.excellent,
    SuitabilityTier.good,
    SuitabilityTier.possible,
    SuitabilityTier.notRecommended,
  ];

  @override
  Widget build(BuildContext context) {
    final groups = <SuitabilityTier, List<BestForProvinceRow>>{};
    for (final r in rankings) {
      groups.putIfAbsent(r.tier, () => []).add(r);
    }
    return Column(
      key: const Key('bestForProvince.list'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final tier in _order)
          if (groups[tier]?.isNotEmpty ?? false)
            _TierGroup(
              key: Key('bestForProvince.tier.${_tierSlug(tier)}'),
              tier: tier,
              rows: groups[tier]!,
            ),
      ],
    );
  }
}

String _tierSlug(SuitabilityTier t) => switch (t) {
  SuitabilityTier.excellent => 'excellent',
  SuitabilityTier.good => 'good',
  SuitabilityTier.possible => 'possible',
  SuitabilityTier.notRecommended => 'notRecommended',
};

class _TierGroup extends StatelessWidget {
  const _TierGroup({required this.tier, required this.rows, super.key});
  final SuitabilityTier tier;
  final List<BestForProvinceRow> rows;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final (label, color, chipTone) = switch (tier) {
      SuitabilityTier.excellent => (
        l10n.bestTierExcellent,
        c.fieldDeep,
        ChipTone.field,
      ),
      SuitabilityTier.good => (l10n.bestTierGood, c.field, ChipTone.field),
      SuitabilityTier.possible => (
        l10n.bestTierPossible,
        c.wheat,
        ChipTone.wheat,
      ),
      SuitabilityTier.notRecommended => (
        l10n.bestTierNotRecommended,
        c.clay,
        ChipTone.clay,
      ),
    };

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 4, bottom: 8),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Container(height: 1, color: c.paperLine)),
                const SizedBox(width: 8),
                Text(
                  '${rows.length}',
                  style: TextStyle(color: c.inkMute, fontSize: 11),
                ),
              ],
            ),
          ),
          for (final row in rows) _TierRow(row: row, chipTone: chipTone),
        ],
      ),
    );
  }
}

class _TierRow extends StatelessWidget {
  const _TierRow({required this.row, required this.chipTone});
  final BestForProvinceRow row;
  final ChipTone chipTone;

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    String name(Crop crop) {
      switch (code) {
        case 'ps':
          return crop.canonicalPashto ?? crop.canonicalDari;
        case 'en':
          return crop.canonicalEnglish ?? crop.canonicalDari;
        default:
          return crop.canonicalDari;
      }
    }

    final share = (row.provincialShare * 100).toStringAsFixed(0);

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 6),
      child: EarthyCard(
        padding: const EdgeInsetsDirectional.all(10),
        child: Row(
          children: [
            CropEmblem(canonicalEnglish: row.crop.canonicalEnglish, size: 36),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                name(row.crop),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            EarthyChip(label: '$share%', tone: chipTone),
          ],
        ),
      ),
    );
  }
}

class _ProvincePicker extends StatelessWidget {
  const _ProvincePicker({
    required this.provinces,
    required this.value,
    required this.onChanged,
  });

  final List<Province> provinces;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    String name(Province p) {
      switch (code) {
        case 'ps':
          return p.namePashto ?? p.nameDari;
        case 'en':
          return p.nameEnglish ?? p.nameDari;
        default:
          return p.nameDari;
      }
    }

    return DropdownButtonFormField<int>(
      key: const Key('bestForProvince.provincePicker'),
      decoration: InputDecoration(
        labelText: l10n.plannerProvinceLabel,
        border: const OutlineInputBorder(),
      ),
      initialValue: value,
      isExpanded: true,
      items: provinces
          .map((p) => DropdownMenuItem(value: p.id, child: Text(name(p))))
          .toList(),
      onChanged: onChanged,
    );
  }
}
