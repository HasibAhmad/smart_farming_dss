// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/app/widgets/fertilizer_bag.dart';
import 'package:smart_farming_dss/app/widgets/time_ring.dart';
import 'package:smart_farming_dss/core/i18n/digits_extension.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/core/pdf/recommendation_pdf.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

final _cropByIdProvider = FutureProvider.family<Crop?, int>(
  (ref, id) => ref.watch(cropRepositoryProvider).getById(id),
);

/// Renders a [Recommendation] with all blocks per CLAUDE.md §4.2.1.
///
/// Save (active) and Export PDF / Share (active in Phase 12) — Schedule
/// reminders ships in Phase 13.
class RecommendationCard extends ConsumerWidget {
  const RecommendationCard({
    required this.recommendation,
    required this.onSave,
    super.key,
    this.savedRowId,
  });

  final Recommendation recommendation;
  final int? savedRowId;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final r = recommendation;

    final sections = <Widget>[];
    var n = 1;
    if (r.fertilizer != null) {
      sections.add(
        _FertilizerSection(
          key: Key('rec.storySection.$n'),
          block: r.fertilizer!,
          localeCode: code,
          number: n,
        ),
      );
      n++;
    }
    if (r.seed != null) {
      sections.add(
        _SeedSection(
          key: Key('rec.storySection.$n'),
          block: r.seed!,
          localeCode: code,
          number: n,
        ),
      );
      n++;
    }
    if (r.calendar != null) {
      sections.add(
        _CalendarSection(
          key: Key('rec.storySection.$n'),
          block: r.calendar!,
          number: n,
        ),
      );
      n++;
    }
    if (r.benchmark != null) {
      sections.add(
        _BenchmarkSection(
          key: Key('rec.storySection.$n'),
          block: r.benchmark!,
          localeCode: code,
          number: n,
        ),
      );
      n++;
    }
    if (r.rotation != null) {
      sections.add(
        _RotationSection(
          key: Key('rec.storySection.$n'),
          block: r.rotation!,
          number: n,
        ),
      );
      n++;
    }
    if (r.market != null) {
      sections.add(
        _MarketSection(
          key: Key('rec.storySection.$n'),
          block: r.market!,
          number: n,
        ),
      );
      n++;
    }
    if (r.warnings.isNotEmpty) {
      sections.add(_WarningsSection(warnings: r.warnings));
    }
    if (r.citations.isNotEmpty) {
      sections.add(_CitationsSection(citations: r.citations));
    }

    return Column(
      key: const Key('recommendation.card'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _HeroSummary(r: r, localeCode: code),
        ...sections,
        const SizedBox(height: 8),
        _ActionsRow(
          recommendation: r,
          savedRowId: savedRowId,
          onSave: onSave,
          futureFeatureLabel: l10n.actionFutureFeature,
        ),
      ],
    );
  }
}

class _HeroSummary extends ConsumerWidget {
  const _HeroSummary({required this.r, required this.localeCode});
  final Recommendation r;
  final String localeCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final cropAsync = ref.watch(_cropByIdProvider(r.inputs.cropId));
    final cropName = cropAsync.value == null
        ? '—'
        : _displayCropName(cropAsync.value!, localeCode);
    final areaJerib = UnitFormatter.number(r.inputs.areaJerib, localeCode);

    return Container(
      key: const Key('rec.hero'),
      margin: const EdgeInsetsDirectional.only(bottom: 12),
      padding: const EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF3DEB3), Color(0xFFF1D6C0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFE6C1A3)),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EarthyTag(
            l10n.recoSourceTag('MAIL_AGRO_1403'),
            variant: TagVariant.wheat,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.recoHeroTitle(areaJerib, cropName),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: c.clayDeep,
            ),
          ),
        ],
      ),
    );
  }
}

String _displayCropName(Crop c, String localeCode) {
  switch (localeCode) {
    case 'ps':
      return c.canonicalPashto ?? c.canonicalDari;
    case 'en':
      return c.canonicalEnglish ?? c.canonicalDari;
    default:
      return c.canonicalDari;
  }
}

// --- Sections -------------------------------------------------------------

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.child,
    this.number,
    this.accent,
  });
  final String title;
  final Widget child;
  final int? number;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final tone = accent ?? c.field;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (number != null) ...[
                    Container(
                      width: 26,
                      height: 26,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: tone,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$number',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Text(
                      title.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.w600,
                        color: c.inkMute,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _FertilizerSection extends StatelessWidget {
  const _FertilizerSection({
    required this.block,
    required this.localeCode,
    required this.number,
    super.key,
  });
  final FertilizerBlock block;
  final String localeCode;
  final int number;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    return _Section(
      title: l10n.recFertilizerTitle,
      number: number,
      accent: c.sky,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _bagRow(
            context,
            label: l10n.recFertilizerUrea,
            value: block.ureaKgPerJerib,
            unit: l10n.unitKilogramShort,
            asset: 'assets/illustrations/fertilizer/urea_bag.svg',
            tint: c.sky,
            countOf50kg: block.ureaKgPerJerib,
            helper: block.ureaKgPerJerib == null
                ? null
                : l10n.recoFertilizerSplitDose(
                    UnitFormatter.number(
                      block.ureaKgPerJerib! / 50,
                      localeCode,
                    ),
                  ),
          ),
          _bagRow(
            context,
            label: l10n.recFertilizerDap,
            value: block.dapKgPerJerib,
            unit: l10n.unitKilogramShort,
            asset: 'assets/illustrations/fertilizer/dap_bag.svg',
            tint: c.clay,
            countOf50kg: block.dapKgPerJerib,
            helper: block.dapKgPerJerib == null
                ? null
                : l10n.recoFertilizerAtSowing(
                    UnitFormatter.number(block.dapKgPerJerib! / 50, localeCode),
                  ),
          ),
          _bagRow(
            context,
            label: l10n.recFertilizerOrganic,
            value: block.organicTonsPerJerib == null
                ? null
                : block.organicTonsPerJerib! * 1000,
            unit: l10n.unitKilogramShort,
            asset: 'assets/illustrations/fertilizer/compost_bag.svg',
            tint: c.soil,
            countOf50kg: block.organicTonsPerJerib == null
                ? null
                : block.organicTonsPerJerib! * 1000 / 50,
            helper: l10n.recoOrganicSpread,
          ),
        ],
      ),
    );
  }

  Widget _bagRow(
    BuildContext context, {
    required String label,
    required double? value,
    required String unit,
    required String asset,
    required Color tint,
    required double? countOf50kg,
    String? helper,
  }) {
    if (value == null) return const SizedBox.shrink();
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Row(
        children: [
          if (countOf50kg != null && countOf50kg > 0)
            FertilizerBag(
              asset: asset,
              count: countOf50kg.clamp(0.5, 6),
              tint: tint,
              bagWidth: 22,
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: tint,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${UnitFormatter.number(value, localeCode)} $unit '
                  '${l10n.recPerJerib}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (helper != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    helper,
                    style: TextStyle(fontSize: 11, color: c.inkMute),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SeedSection extends StatelessWidget {
  const _SeedSection({
    required this.block,
    required this.localeCode,
    required this.number,
    super.key,
  });
  final SeedBlock block;
  final String localeCode;
  final int number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final hasDrill =
        block.drillKgPerJeribMin != null || block.drillKgPerJeribMax != null;
    final hasBroadcast =
        block.broadcastKgPerJeribMin != null ||
        block.broadcastKgPerJeribMax != null;
    return _Section(
      title: l10n.recSeedTitle,
      number: number,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasDrill)
            Expanded(
              child: _SeedMethodTile(
                icon: Icons.straighten,
                tone: _SeedTone.field,
                label: l10n.recSeedDrill,
                perJeribMin: block.drillKgPerJeribMin,
                perJeribMax: block.drillKgPerJeribMax,
                totalMin: block.drillKgTotalMin,
                totalMax: block.drillKgTotalMax,
                localeCode: localeCode,
                l10n: l10n,
              ),
            ),
          if (hasDrill && hasBroadcast) const SizedBox(width: 10),
          if (hasBroadcast)
            Expanded(
              child: _SeedMethodTile(
                icon: Icons.scatter_plot,
                tone: _SeedTone.wheat,
                label: l10n.recSeedBroadcast,
                perJeribMin: block.broadcastKgPerJeribMin,
                perJeribMax: block.broadcastKgPerJeribMax,
                totalMin: block.broadcastKgTotalMin,
                totalMax: block.broadcastKgTotalMax,
                localeCode: localeCode,
                l10n: l10n,
              ),
            ),
        ],
      ),
    );
  }
}

enum _SeedTone { field, wheat }

class _SeedMethodTile extends StatelessWidget {
  const _SeedMethodTile({
    required this.icon,
    required this.tone,
    required this.label,
    required this.perJeribMin,
    required this.perJeribMax,
    required this.totalMin,
    required this.totalMax,
    required this.localeCode,
    required this.l10n,
  });
  final IconData icon;
  final _SeedTone tone;
  final String label;
  final double? perJeribMin;
  final double? perJeribMax;
  final double? totalMin;
  final double? totalMax;
  final String localeCode;
  final AppL10n l10n;

  String _fmt(double? min, double? max) {
    if (min == null && max == null) return '—';
    final lo = UnitFormatter.number(min ?? max, localeCode);
    final hi = max == null || max == min
        ? ''
        : '–${UnitFormatter.number(max, localeCode)}';
    return '$lo$hi';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final (bg, fg) = switch (tone) {
      _SeedTone.field => (c.fieldTint, c.fieldDeep),
      _SeedTone.wheat => (c.wheatTint, const Color(0xFF6B4920)),
    };
    return Container(
      padding: const EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.paperLine),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: fg, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: fg,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _fmt(perJeribMin, perJeribMax),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                l10n.unitKilogramShort,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.inkSoft,
                ),
              ),
            ],
          ),
          Text(
            l10n.recPerJerib,
            style: TextStyle(fontSize: 11, color: c.inkMute),
          ),
          const SizedBox(height: 6),
          Text(
            '${l10n.recTotal}: ${_fmt(totalMin, totalMax)} '
            '${l10n.unitKilogramShort}',
            style: TextStyle(fontSize: 11, color: c.inkSoft),
          ),
        ],
      ),
    );
  }
}

class _CalendarSection extends StatelessWidget {
  const _CalendarSection({
    required this.block,
    required this.number,
    super.key,
  });
  final CalendarBlock block;
  final int number;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    String label;
    switch (block.status) {
      case CalendarStatus.beforeWindow:
        label = l10n.recCalendarBefore;
      case CalendarStatus.windowOpen:
        label = l10n.recCalendarOpen;
      case CalendarStatus.windowClosing:
        label = l10n.recCalendarClosing;
      case CalendarStatus.windowClosedUntilNextYear:
        label = l10n.recCalendarClosed;
      case CalendarStatus.noData:
        label = l10n.recCalendarNoData;
    }
    final lines = <String>[];
    if (block.daysUntilSowOpens != null && block.daysUntilSowOpens! > 0) {
      lines.add(l10n.todaySowOpensInDays(block.daysUntilSowOpens!));
    }
    if (block.daysUntilSowCloses != null && block.daysUntilSowCloses! > 0) {
      lines.add(l10n.todaySowClosesInDays(block.daysUntilSowCloses!));
    }
    if (block.daysUntilHarvestStart != null &&
        block.daysUntilHarvestStart! > 0) {
      lines.add(l10n.todayHarvestInDays(block.daysUntilHarvestStart!));
    }
    final (progress, ringLabel, ringColor) = _ringFor(context, block);
    final hasRing = block.status != CalendarStatus.noData;
    return _Section(
      title: l10n.recCalendarTitle,
      number: number,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasRing) ...[
            TimeRing(
              progress: progress,
              label: ringLabel,
              sub: 'days',
              size: 84,
              color: ringColor,
            ),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (lines.isNotEmpty) const SizedBox(height: 4),
                for (final l in lines)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 2),
                    child: Text(
                      l,
                      style: TextStyle(fontSize: 12, color: c.inkSoft),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Returns `(progress 0..1, center label, accent color)` driving the
  /// TimeRing. Closing windows tint clay (urgent); open windows stay
  /// field-green; pre-window uses sky for "wait".
  (double, String, Color) _ringFor(BuildContext context, CalendarBlock b) {
    final c = context.earthy;
    switch (b.status) {
      case CalendarStatus.windowOpen:
        final daysLeft = b.daysUntilSowCloses ?? 0;
        return (0.5, '${context.fmtInt(daysLeft)}d', c.field);
      case CalendarStatus.windowClosing:
        final daysLeft = b.daysUntilSowCloses ?? 0;
        return (0.85, '${context.fmtInt(daysLeft)}d', c.clay);
      case CalendarStatus.beforeWindow:
        final daysAway = b.daysUntilSowOpens ?? 0;
        return (0.15, '${context.fmtInt(daysAway)}d', c.sky);
      case CalendarStatus.windowClosedUntilNextYear:
        return (1.0, '—', c.inkMute);
      case CalendarStatus.noData:
        return (0, '?', c.inkMute);
    }
  }
}

class _BenchmarkSection extends StatelessWidget {
  const _BenchmarkSection({
    required this.block,
    required this.localeCode,
    required this.number,
    super.key,
  });
  final YieldBenchmark block;
  final String localeCode;
  final int number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    Widget bar(String label, double? value, double maxValue, Color color) {
      final pct = (value == null || maxValue == 0)
          ? 0.0
          : (value / maxValue).clamp(0.0, 1.0);
      return Padding(
        padding: const EdgeInsetsDirectional.only(bottom: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$label: ${value == null ? '—' : '${UnitFormatter.number(value, localeCode, fractionDigits: 2)} ${l10n.unitTonsPerHectare}'}',
            ),
            const SizedBox(height: 2),
            LinearProgressIndicator(value: pct, color: color),
          ],
        ),
      );
    }

    final maxV = [
      block.provincialAverageTPerHa ?? 0,
      block.nationalAverageTPerHa ?? 0,
      block.targetYieldTPerHa ?? 0,
    ].reduce((a, b) => a > b ? a : b);

    return _Section(
      title: l10n.recBenchmarkTitle,
      number: number,
      accent: context.earthy.wheat,
      child: Column(
        children: [
          bar(
            l10n.recBenchmarkProvincial,
            block.provincialAverageTPerHa,
            maxV,
            Colors.green,
          ),
          bar(
            l10n.recBenchmarkNational,
            block.nationalAverageTPerHa,
            maxV,
            Colors.blue,
          ),
          bar(
            l10n.recBenchmarkTarget,
            block.targetYieldTPerHa,
            maxV,
            Colors.orange,
          ),
        ],
      ),
    );
  }
}

class _RotationSection extends StatelessWidget {
  const _RotationSection({
    required this.block,
    required this.number,
    super.key,
  });
  final RotationFeedback block;
  final int number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    String reason;
    switch (block.reasonKey) {
      case 'rotation.heuristic_same_family':
        reason = l10n.rotationReasonHeuristicSameFamily;
      case 'rotation.heuristic_neutral':
        reason = l10n.rotationReasonHeuristicNeutral;
      default:
        reason = l10n.rotationReasonExplicit;
    }
    return _Section(
      title: l10n.recRotationTitle,
      number: number,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.recRotationScore(block.score)),
          const SizedBox(height: 4),
          Text(reason),
          if (block.fromHeuristic) ...[
            const SizedBox(height: 4),
            Text(
              '(${l10n.labelFromHeuristic})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _MarketSection extends StatelessWidget {
  const _MarketSection({required this.block, required this.number, super.key});
  final FertilizerMarket block;
  final int number;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return _Section(
      title: l10n.recMarketTitle,
      number: number,
      child: Text(l10n.recMarketBody(block.sourceYearSolarHijri)),
    );
  }
}

class _WarningsSection extends StatelessWidget {
  const _WarningsSection({required this.warnings});
  final List<RecommendationWarning> warnings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    String msg(RecommendationWarning w) {
      switch (w.messageKey) {
        case 'warningNoAgronomicData':
          return l10n.warningNoAgronomicData;
        case 'warningAboveProvincialP90':
          return l10n.warningAboveProvincialP90(
            w.args.isNotEmpty ? w.args[0] : '?',
            w.args.length > 1 ? w.args[1] : '?',
          );
        case 'warningRequiresExpertReview':
          return l10n.warningRequiresExpertReview;
        case 'warningRotationFromHeuristic':
          return l10n.warningRotationFromHeuristic;
        case 'warningNoCalendarData':
          return l10n.warningNoCalendarData;
        case 'warningNoTodayProvided':
          return l10n.warningNoTodayProvided;
        case 'warningNoProductionData':
          return l10n.warningNoProductionData;
        default:
          return w.code;
      }
    }

    IconData iconFor(WarningSeverity s) {
      switch (s) {
        case WarningSeverity.info:
          return Icons.info_outline;
        case WarningSeverity.caution:
          return Icons.warning_amber;
        case WarningSeverity.blocker:
          return Icons.block;
      }
    }

    return _Section(
      title: l10n.recWarningsTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final w in warnings)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(iconFor(w.severity), size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(msg(w))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _CitationsSection extends StatelessWidget {
  const _CitationsSection({required this.citations});
  final List<dynamic> citations;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return _Section(
      title: l10n.recCitationsTitle,
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          for (final c in citations)
            Chip(
              label: Text((c as dynamic).key as String),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}

class _ActionsRow extends ConsumerWidget {
  const _ActionsRow({
    required this.recommendation,
    required this.savedRowId,
    required this.onSave,
    required this.futureFeatureLabel,
  });
  final Recommendation recommendation;
  final int? savedRowId;
  final VoidCallback onSave;
  final String futureFeatureLabel;

  Future<void> _exportPdf(BuildContext context, WidgetRef ref) async {
    final l10n = AppL10n.of(context);
    final code = ref.read(localeProvider).languageCode;
    final cropRepo = ref.read(cropRepositoryProvider);
    final crop = await cropRepo.getById(recommendation.inputs.cropId);
    final cropName = crop == null
        ? '?'
        : (code == 'ps'
              ? (crop.canonicalPashto ?? crop.canonicalDari)
              : code == 'en'
              ? (crop.canonicalEnglish ?? crop.canonicalDari)
              : crop.canonicalDari);
    final bytes = await const RecommendationPdfBuilder().build(
      rec: recommendation,
      localeCode: code,
      cropName: cropName,
      title: l10n.plannerTitle,
      labels: pdfLabelsFor(l10n),
    );
    if (!context.mounted) return;
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'recommendation_${recommendation.id}_$code.pdf',
    );
  }

  Future<void> _scheduleReminders(BuildContext context, WidgetRef ref) async {
    final l10n = AppL10n.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final farmId = recommendation.inputs.farmId;
    if (farmId == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.remindersNeedFarm)));
      return;
    }
    final triggers = await ref
        .read(notificationOrchestratorProvider)
        .scheduleForCropOnFarm(
          farmId: farmId,
          cropId: recommendation.inputs.cropId,
        );
    if (!context.mounted) return;
    final text = triggers.isEmpty
        ? l10n.remindersNoCalendarData
        : l10n.remindersScheduled;
    messenger.showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final canSchedule = recommendation.inputs.farmId != null;

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.icon(
            key: const Key('rec.save'),
            onPressed: savedRowId == null ? onSave : null,
            icon: Icon(savedRowId == null ? Icons.save : Icons.check),
            label: Text(l10n.actionSavePlan),
          ),
          OutlinedButton.icon(
            key: const Key('rec.exportPdf'),
            onPressed: () => _exportPdf(context, ref),
            icon: const Icon(Icons.print),
            label: Text(l10n.actionPrint),
          ),
          OutlinedButton.icon(
            key: const Key('rec.scheduleReminders'),
            onPressed: canSchedule
                ? () => _scheduleReminders(context, ref)
                : null,
            icon: const Icon(Icons.notifications_active),
            label: Text(l10n.actionScheduleReminders),
          ),
          OutlinedButton.icon(
            key: const Key('rec.share'),
            onPressed: () => _exportPdf(context, ref),
            icon: const Icon(Icons.share),
            label: Text(l10n.actionShare),
          ),
        ],
      ),
    );
  }
}

/// Locale-aware label map handed to [RecommendationPdfBuilder.build]. Kept
/// alongside the card because the PDF builder lives in `core/` (no
/// AppL10n dependency in `core/`).
Map<String, String> pdfLabelsFor(AppL10n l10n) => {
  'fertilizer': l10n.recFertilizerTitle,
  'urea': l10n.recFertilizerUrea,
  'dap': l10n.recFertilizerDap,
  'organic': l10n.recFertilizerOrganic,
  'perJerib': l10n.recPerJerib,
  'total': l10n.recTotal,
  'seed': l10n.recSeedTitle,
  'drill': l10n.recSeedDrill,
  'broadcast': l10n.recSeedBroadcast,
  'calendar': l10n.recCalendarTitle,
  'status': l10n.recCalendarTitle,
  'statusBefore': l10n.recCalendarBefore,
  'statusOpen': l10n.recCalendarOpen,
  'statusClosing': l10n.recCalendarClosing,
  'statusClosed': l10n.recCalendarClosed,
  'statusNoData': l10n.recCalendarNoData,
  'daysUntilSowOpens': l10n.todaySowOpensInDays(0),
  'daysUntilSowCloses': l10n.todaySowClosesInDays(0),
  'daysUntilHarvest': l10n.todayHarvestInDays(0),
  'benchmark': l10n.recBenchmarkTitle,
  'provincialAvg': l10n.recBenchmarkProvincial,
  'nationalAvg': l10n.recBenchmarkNational,
  'target': l10n.recBenchmarkTarget,
  'rotation': l10n.recRotationTitle,
  'score': l10n.recRotationScore(0),
  'reason': l10n.rotationReasonExplicit,
  'warnings': l10n.recWarningsTitle,
  'citations': l10n.recCitationsTitle,
};
