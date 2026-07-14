// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/calendar_gantt.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_chip.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/app/widgets/province_map.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/features/knowledge/crop_catalog/crop_detail_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

final _allProvincesProvider = FutureProvider<List<Province>>(
  (ref) => ref.watch(provinceRepositoryProvider).getAll(),
);

class CropDetailScreen extends ConsumerWidget {
  const CropDetailScreen({required this.cropId, super.key});
  final int cropId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final dataAsync = ref.watch(cropDetailProvider(cropId));
    final c = context.earthy;

    return Scaffold(
      appBar: AppBar(
        title: dataAsync.maybeWhen(
          data: (d) => Text(_localizedName(d.crop, code)),
          orElse: () => Text(l10n.knowledgeCropCatalog),
        ),
      ),
      body: dataAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (d) => DefaultTabController(
          // Phase F: the test contract uses `cropDetail.list` to assert
          // the screen rendered. Putting it on the outer DefaultTabController
          // preserves the contract while migrating the layout to tabs.
          key: const Key('cropDetail.list'),
          length: 4,
          child: Column(
            children: [
              _Hero(
                crop: d.crop,
                code: code,
                calendar: d.calendar,
                tier: d.activeFarmTier,
              ),
              TabBar(
                key: const Key('cropDetail.tabs'),
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                indicatorColor: c.field,
                labelColor: c.field,
                unselectedLabelColor: c.inkMute,
                dividerColor: c.paperLine,
                tabs: [
                  Tab(text: l10n.cropDetailTabCalendar),
                  Tab(text: l10n.cropDetailTabFertilizer),
                  Tab(text: l10n.cropDetailTabProduction),
                  Tab(text: l10n.cropDetailTabRotation),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _CalendarTab(d: d, code: code),
                    _FertilizerTab(d: d, code: code),
                    _ProductionTab(d: d, code: code),
                    _RotationTab(d: d, code: code),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Hero ---------------------------------------------------------------

class _Hero extends StatelessWidget {
  const _Hero({
    required this.crop,
    required this.code,
    this.calendar,
    this.tier,
  });
  final Crop crop;
  final String code;
  final CalendarWindow? calendar;
  final SuitabilityTier? tier;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);

    final nameLine = [
      crop.canonicalDari,
      if (crop.canonicalPashto != null) crop.canonicalPashto!,
      if (crop.canonicalEnglish != null) crop.canonicalEnglish!,
    ].join(' · ');

    final tagText = [
      if (crop.cropCategory != null) crop.cropCategory!,
      if (crop.scientificName != null) crop.scientificName!,
    ].join(' · ');

    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 14, 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.wheatTint, c.paperDeep],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CropEmblem(canonicalEnglish: crop.canonicalEnglish, size: 88),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (tagText.isNotEmpty)
                      EarthyTag(tagText, variant: TagVariant.wheat),
                    const SizedBox(height: 4),
                    Text(
                      _localizedName(crop, code),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: c.clayDeep,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      nameLine,
                      style: TextStyle(fontSize: 12, color: c.inkSoft),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _statTile(
                  context,
                  l10n.cropDetailSowStart,
                  _windowLabel(calendar?.sowStart, calendar?.sowEnd, code),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _statTile(
                  context,
                  l10n.cropDetailHarvestStart,
                  _windowLabel(
                    calendar?.harvestStart,
                    calendar?.harvestEnd,
                    code,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _statTile(
                  context,
                  l10n.cropDetailSuitabilityTitle,
                  _tierLabel(tier, l10n),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _statTile(BuildContext ctx, String label, String value) {
  final c = ctx.earthy;
  return Container(
    padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 9.5,
            color: c.inkMute,
            letterSpacing: 0.6,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}

String _windowLabel(CalendarPoint? start, CalendarPoint? end, String code) {
  if (start == null || end == null) return '—';
  final months = _monthListFor(code);
  final s = months[start.month];
  final e = months[end.month];
  return s == e ? s : '$s–$e';
}

List<String> _monthListFor(String code) {
  switch (code) {
    case 'ps':
      return solarHijriMonthsPashto;
    case 'en':
      return solarHijriMonthsEnglish;
    default:
      return solarHijriMonthsDari;
  }
}

String _tierLabel(SuitabilityTier? t, AppL10n l10n) {
  if (t == null) return '—';
  switch (t) {
    case SuitabilityTier.excellent:
      return l10n.bestTierExcellent;
    case SuitabilityTier.good:
      return l10n.bestTierGood;
    case SuitabilityTier.possible:
      return l10n.bestTierPossible;
    case SuitabilityTier.notRecommended:
      return l10n.bestTierNotRecommended;
  }
}

// --- Section wrapper ----------------------------------------------------

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: EarthyCard(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                color: c.inkMute,
              ),
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}

// --- Calendar tab -------------------------------------------------------

class _CalendarTab extends StatelessWidget {
  const _CalendarTab({required this.d, required this.code});
  final CropDetailData d;
  final String code;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return ListView(
      padding: const EdgeInsetsDirectional.all(16),
      children: [
        if (d.calendar != null) ...[
          _Section(
            title: l10n.cropDetailMiniGanttCaption,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CalendarGantt(window: d.calendar!),
                const SizedBox(height: 10),
                _GanttLegend(),
              ],
            ),
          ),
          _CalendarMini(window: d.calendar!, code: code),
        ],
        if (d.crop.notes != null && d.crop.notes!.isNotEmpty)
          _Notes(text: d.crop.notes!),
      ],
    );
  }
}

class _GanttLegend extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    Widget item(Color color, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        item(c.field, l10n.cropDetailSowWindow),
        item(c.wheat, l10n.cropDetailHarvestWindow),
      ],
    );
  }
}

class _CalendarMini extends StatelessWidget {
  const _CalendarMini({required this.window, required this.code});
  final CalendarWindow window;
  final String code;

  String _pointLabel(CalendarPoint? p) {
    if (p == null) return '—';
    return '${_localizeDigits(p.week.toString(), code)} · ${_monthName(p.month, code)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return _Section(
      title: l10n.cropDetailCalendarTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${l10n.cropDetailSowStart}: ${_pointLabel(window.sowStart)}'),
          Text('${l10n.cropDetailSowEnd}: ${_pointLabel(window.sowEnd)}'),
          Text(
            '${l10n.cropDetailHarvestStart}: ${_pointLabel(window.harvestStart)}',
          ),
          Text(
            '${l10n.cropDetailHarvestEnd}: ${_pointLabel(window.harvestEnd)}',
          ),
          if (!window.hasCompleteData) ...[
            const SizedBox(height: 8),
            Text(
              l10n.warningNoCalendarData,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    );
  }
}

String _monthName(int m, String code) {
  switch (code) {
    case 'ps':
      return solarHijriMonthsPashto[m];
    case 'en':
      return solarHijriMonthsEnglish[m];
    default:
      return solarHijriMonthsDari[m];
  }
}

String _localizeDigits(String input, String code) {
  if (code == 'en') return input;
  const eastern = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
  final buffer = StringBuffer();
  for (final ch in input.split('')) {
    final c = ch.codeUnitAt(0);
    buffer.write(c >= 0x30 && c <= 0x39 ? eastern[c - 0x30] : ch);
  }
  return buffer.toString();
}

// --- Fertilizer tab -----------------------------------------------------

class _FertilizerTab extends StatelessWidget {
  const _FertilizerTab({required this.d, required this.code});
  final CropDetailData d;
  final String code;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsetsDirectional.all(16),
      children: [
        if (d.guideline != null)
          _FertilizerAtAGlance(g: d.guideline!, code: code),
        if (d.guideline?.remarks != null && d.guideline!.remarks!.isNotEmpty)
          _Notes(text: d.guideline!.remarks!),
      ],
    );
  }
}

class _FertilizerAtAGlance extends StatelessWidget {
  const _FertilizerAtAGlance({required this.g, required this.code});
  final AgronomicGuideline g;
  final String code;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    String row(String label, double? value, String unit) {
      if (value == null) return '$label: —';
      return '$label: ${UnitFormatter.number(value, code, fractionDigits: 2)} $unit ${l10n.recPerJerib}';
    }

    return _Section(
      title: l10n.cropDetailFertilizerTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            row(
              l10n.recFertilizerUrea,
              g.ureaKgPerJerib,
              l10n.unitKilogramShort,
            ),
          ),
          Text(
            row(l10n.recFertilizerDap, g.dapKgPerJerib, l10n.unitKilogramShort),
          ),
          Text(
            row(l10n.recFertilizerOrganic, g.organicTonsPerJerib, l10n.unitTon),
          ),
        ],
      ),
    );
  }
}

// --- Production tab -----------------------------------------------------

class _ProductionTab extends ConsumerWidget {
  const _ProductionTab({required this.d, required this.code});
  final CropDetailData d;
  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final provincesAsync = ref.watch(_allProvincesProvider);

    return ListView(
      padding: const EdgeInsetsDirectional.all(16),
      children: [
        if (d.productionByProvince.isNotEmpty)
          provincesAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (_, _) => const SizedBox.shrink(),
            data: (provinces) => _Section(
              title: l10n.cropDetailMapCaption,
              child: ProvinceMap(
                stats: d.productionByProvince,
                provinces: provinces,
              ),
            ),
          ),
        if (d.productionByProvince.isNotEmpty)
          _ProvincialProduction(stats: d.productionByProvince, code: code),
      ],
    );
  }
}

class _ProvincialProduction extends ConsumerWidget {
  const _ProvincialProduction({required this.stats, required this.code});
  final List<ProductionStat> stats;
  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    return _Section(
      title: l10n.cropDetailProductionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final s in stats.take(10))
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 4),
              child: _ProvinceLine(stat: s, code: code),
            ),
          if (stats.length > 10)
            Text(
              '+${stats.length - 10} ${l10n.cropDetailMoreProvinces}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}

class _ProvinceLine extends ConsumerWidget {
  const _ProvinceLine({required this.stat, required this.code});
  final ProductionStat stat;
  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final id = stat.provinceId;
    if (id == null) return const SizedBox.shrink();

    final provAsync = ref.watch(provinceRepositoryProvider).getById(id);
    return FutureBuilder<Province?>(
      future: provAsync,
      builder: (_, snap) {
        final name = _localizedProvinceName(snap.data, code) ?? '...';
        final ah = stat.areaHa;
        final yt = stat.yieldTPerHa;
        final area = ah == null
            ? '—'
            : UnitFormatter.withUnit(ah, l10n.unitHectare, code);
        final ytph = yt == null
            ? '—'
            : UnitFormatter.withUnit(
                yt,
                l10n.unitTonsPerHectare,
                code,
                fractionDigits: 2,
              );
        return Text('$name  ·  $area  ·  $ytph');
      },
    );
  }
}

String? _localizedProvinceName(Province? p, String code) {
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

// --- Rotation tab -------------------------------------------------------

class _RotationTab extends StatelessWidget {
  const _RotationTab({required this.d, required this.code});
  final CropDetailData d;
  final String code;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsetsDirectional.all(16),
      children: [
        if (d.bestPredecessors.isNotEmpty || d.bestSuccessors.isNotEmpty)
          _Rotation(
            preds: d.bestPredecessors,
            succs: d.bestSuccessors,
            code: code,
          ),
      ],
    );
  }
}

class _Rotation extends ConsumerWidget {
  const _Rotation({
    required this.preds,
    required this.succs,
    required this.code,
  });
  final List<RotationRule> preds;
  final List<RotationRule> succs;
  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    return _Section(
      title: l10n.cropDetailRotationTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (preds.isNotEmpty) ...[
            Text(
              l10n.cropDetailBestPredecessors,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            for (final r in preds)
              _RotationLine(otherCropId: r.predecessorCropId, score: r.score),
            const SizedBox(height: 8),
          ],
          if (succs.isNotEmpty) ...[
            Text(
              l10n.cropDetailBestSuccessors,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            for (final r in succs)
              _RotationLine(otherCropId: r.successorCropId, score: r.score),
          ],
        ],
      ),
    );
  }
}

class _RotationLine extends ConsumerWidget {
  const _RotationLine({required this.otherCropId, required this.score});
  final int otherCropId;
  final int score;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = Localizations.localeOf(context).languageCode;
    final cropAsync = ref.watch(cropRepositoryProvider).getById(otherCropId);
    return FutureBuilder<Crop?>(
      future: cropAsync,
      builder: (_, snap) {
        final name = snap.data == null
            ? '...'
            : _localizedName(snap.data!, code);
        final scoreLabel = score >= 0 ? '+$score' : '$score';
        final tone = switch (score) {
          2 || 1 => ChipTone.field,
          0 => ChipTone.neutral,
          -1 => ChipTone.wheat,
          _ => ChipTone.clay,
        };
        return Padding(
          padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(child: Text(name)),
              const SizedBox(width: 8),
              EarthyChip(label: scoreLabel, tone: tone, dense: true),
            ],
          ),
        );
      },
    );
  }
}

// --- Notes --------------------------------------------------------------

class _Notes extends StatelessWidget {
  const _Notes({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return _Section(title: l10n.cropDetailNotesTitle, child: Text(text));
  }
}

String _localizedName(Crop c, String code) {
  switch (code) {
    case 'ps':
      return c.canonicalPashto ?? c.canonicalDari;
    case 'en':
      return c.canonicalEnglish ?? c.canonicalDari;
    default:
      return c.canonicalDari;
  }
}
