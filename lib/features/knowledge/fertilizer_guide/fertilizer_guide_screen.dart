// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/app/widgets/fertilizer_bag.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Fertilizer guide (CLAUDE.md §4.4.2). One card per fertilizer (Urea, DAP,
/// NPK, Organic) with composition, application timing, common mistakes, and
/// market availability. Phase 18 redesign: each card opens with an emblem
/// hero (FertilizerBag + tone tag) so the four types are visually distinct
/// at a glance.
class FertilizerGuideScreen extends StatelessWidget {
  const FertilizerGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final cards = <_FertCard>[
      _FertCard(
        keyName: 'fert.urea',
        title: l10n.recFertilizerUrea,
        composition: l10n.fertGuideUreaComposition,
        timing: l10n.fertGuideUreaTiming,
        mistakes: l10n.fertGuideUreaMistakes,
        market: l10n.fertGuideUreaMarket,
        asset: 'assets/illustrations/fertilizer/urea_bag.svg',
        bagTint: c.sky,
        tagVariant: TagVariant.sky,
        kindLabel: 'SYNTHETIC-N',
      ),
      _FertCard(
        keyName: 'fert.dap',
        title: l10n.recFertilizerDap,
        composition: l10n.fertGuideDapComposition,
        timing: l10n.fertGuideDapTiming,
        mistakes: l10n.fertGuideDapMistakes,
        market: l10n.fertGuideDapMarket,
        asset: 'assets/illustrations/fertilizer/dap_bag.svg',
        bagTint: c.clay,
        tagVariant: TagVariant.clay,
        kindLabel: 'SYNTHETIC-NP',
      ),
      _FertCard(
        keyName: 'fert.npk',
        title: l10n.fertGuideNpkTitle,
        composition: l10n.fertGuideNpkComposition,
        timing: l10n.fertGuideNpkTiming,
        mistakes: l10n.fertGuideNpkMistakes,
        market: l10n.fertGuideNpkMarket,
        asset: 'assets/illustrations/fertilizer/urea_bag.svg',
        bagTint: c.field,
        tagVariant: TagVariant.field,
        kindLabel: 'COMPLETE',
      ),
      _FertCard(
        keyName: 'fert.organic',
        title: l10n.recFertilizerOrganic,
        composition: l10n.fertGuideOrganicComposition,
        timing: l10n.fertGuideOrganicTiming,
        mistakes: l10n.fertGuideOrganicMistakes,
        market: l10n.fertGuideOrganicMarket,
        asset: 'assets/illustrations/fertilizer/compost_bag.svg',
        bagTint: c.soil,
        tagVariant: TagVariant.soil,
        kindLabel: 'ORGANIC',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.knowledgeFertilizerGuide)),
      body: ListView(
        key: const Key('fert.list'),
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          for (final card in cards)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 12),
              child: card.build(context),
            ),
        ],
      ),
    );
  }
}

class _FertCard {
  const _FertCard({
    required this.keyName,
    required this.title,
    required this.composition,
    required this.timing,
    required this.mistakes,
    required this.market,
    required this.asset,
    required this.bagTint,
    required this.tagVariant,
    required this.kindLabel,
  });
  final String keyName;
  final String title;
  final String composition;
  final String timing;
  final String mistakes;
  final String market;
  final String asset;
  final Color bagTint;
  final TagVariant tagVariant;
  final String kindLabel;

  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    return EarthyCard(
      key: Key(keyName),
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FertilizerBag(
                asset: asset,
                count: 1.5,
                tint: bagTint,
                bagWidth: 26,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EarthyTag(kindLabel, variant: tagVariant),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(height: 1, color: c.paperLine),
          const SizedBox(height: 12),
          _Field(
            icon: Icons.science_outlined,
            label: l10n.fertGuideComposition,
            body: composition,
          ),
          _Field(
            icon: Icons.schedule,
            label: l10n.fertGuideTiming,
            body: timing,
          ),
          _Field(
            icon: Icons.report_problem_outlined,
            label: l10n.fertGuideMistakes,
            body: mistakes,
          ),
          _Field(
            icon: Icons.storefront_outlined,
            label: l10n.fertGuideMarket,
            body: market,
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.icon, required this.label, required this.body});
  final IconData icon;
  final String label;
  final String body;
  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: c.inkMute),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: c.inkMute,
                  ),
                ),
                const SizedBox(height: 2),
                Text(body, style: const TextStyle(fontSize: 13, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
