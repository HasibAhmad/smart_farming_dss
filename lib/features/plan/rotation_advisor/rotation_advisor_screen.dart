// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_chip.dart';
import 'package:smart_farming_dss/core/i18n/digits_extension.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/features/plan/rotation_advisor/rotation_advisor_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

final _allCropsProvider = FutureProvider<List<Crop>>(
  (ref) => ref.watch(cropRepositoryProvider).getAll(),
);

final _cropByIdProvider = FutureProvider.family<Crop?, int>(
  (ref, id) => ref.watch(cropRepositoryProvider).getById(id),
);

class RotationAdvisorScreen extends ConsumerWidget {
  const RotationAdvisorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final cropsAsync = ref.watch(_allCropsProvider);
    final rankingsAsync = ref.watch(rotationRankingsProvider);
    final previousId = ref.watch(rotationAdvisorPreviousCropProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rotationAdvisorTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          if (previousId != null) ...[
            _AfterCropHero(previousId: previousId),
            const SizedBox(height: 12),
          ],
          cropsAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (crops) => _PrevCropPicker(
              crops: crops,
              value: previousId,
              onChanged: (id) =>
                  ref.read(rotationAdvisorPreviousCropProvider.notifier).state =
                      id,
            ),
          ),
          const SizedBox(height: 16),
          if (previousId == null)
            Padding(
              padding: const EdgeInsetsDirectional.all(16),
              child: Text(
                l10n.rotationAdvisorEmpty,
                style: TextStyle(color: c.inkMute),
              ),
            )
          else
            rankingsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('$e'),
              data: (rankings) => Column(
                key: const Key('rotation.list'),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [for (final r in rankings) _RankingTile(ranking: r)],
              ),
            ),
        ],
      ),
    );
  }
}

class _AfterCropHero extends ConsumerWidget {
  const _AfterCropHero({required this.previousId});
  final int previousId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final cropAsync = ref.watch(_cropByIdProvider(previousId));
    final rankingsAsync = ref.watch(rotationRankingsProvider);
    final crop = cropAsync.value;
    if (crop == null) return const SizedBox.shrink();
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

    final count = rankingsAsync.value?.length ?? 0;

    return EarthyCard(
      key: const Key('rotation.afterCropHero'),
      padding: const EdgeInsetsDirectional.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.rotationAfterCropLabel.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: c.inkMute,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              CropEmblem(canonicalEnglish: crop.canonicalEnglish, size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name(crop),
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.rotationCandidatesEvaluated(context.fmtInt(count)),
                      style: TextStyle(fontSize: 11, color: c.inkMute),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrevCropPicker extends StatelessWidget {
  const _PrevCropPicker({
    required this.crops,
    required this.value,
    required this.onChanged,
  });

  final List<Crop> crops;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    String name(Crop c) {
      switch (code) {
        case 'ps':
          return c.canonicalPashto ?? c.canonicalDari;
        case 'en':
          return c.canonicalEnglish ?? c.canonicalDari;
        default:
          return c.canonicalDari;
      }
    }

    return DropdownButtonFormField<int>(
      key: const Key('rotation.prevPicker'),
      decoration: InputDecoration(
        labelText: l10n.rotationAdvisorPreviousLabel,
        border: const OutlineInputBorder(),
      ),
      initialValue: value,
      isExpanded: true,
      items: crops
          .map((c) => DropdownMenuItem(value: c.id, child: Text(name(c))))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _RankingTile extends StatelessWidget {
  const _RankingTile({required this.ranking});
  final RotationRanking ranking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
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

    final tone = switch (ranking.score) {
      2 || 1 => ChipTone.field,
      0 => ChipTone.neutral,
      -1 => ChipTone.wheat,
      _ => ChipTone.clay,
    };

    final scoreLabel = ranking.score >= 0
        ? '+${ranking.score}'
        : '${ranking.score}';

    String reason;
    switch (ranking.reasonKey) {
      case 'rotation.heuristic_same_family':
        reason = l10n.rotationReasonHeuristicSameFamily;
      case 'rotation.heuristic_neutral':
        reason = l10n.rotationReasonHeuristicNeutral;
      default:
        reason = l10n.rotationReasonExplicit;
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 8),
      child: EarthyCard(
        padding: const EdgeInsetsDirectional.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CropEmblem(canonicalEnglish: ranking.candidate.canonicalEnglish),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          name(ranking.candidate),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      EarthyChip(label: scoreLabel, tone: tone, dense: true),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    reason,
                    style: TextStyle(
                      fontSize: 12,
                      color: c.inkSoft,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
