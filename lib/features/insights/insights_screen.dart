// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/units/area_units.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/features/insights/insights_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Insights tab landing — 4 sub-sections (history, aggregate, province
/// profile selector, yield benchmarking) per CLAUDE.md §4.5.
class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.insights),
          bottom: TabBar(
            key: const Key('insights.tabs'),
            isScrollable: true,
            indicatorColor: context.earthy.field,
            labelColor: context.earthy.field,
            unselectedLabelColor: context.earthy.inkMute,
            dividerColor: context.earthy.paperLine,
            tabs: [
              Tab(text: l10n.insightsTabHistory),
              Tab(text: l10n.insightsTabAggregate),
              Tab(text: l10n.insightsTabProvince),
              Tab(text: l10n.insightsTabBenchmark),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _HistoryTab(),
            _AggregateTab(),
            _ProvinceProfileTab(),
            _YieldBenchmarkTab(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// History
// ---------------------------------------------------------------------------

class _HistoryTab extends ConsumerWidget {
  const _HistoryTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final recsAsync = ref.watch(allRecommendationsProvider);

    return recsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (recs) {
        if (recs.isEmpty) {
          return Center(child: Text(l10n.insightsHistoryEmpty));
        }
        return ListView.builder(
          key: const Key('insights.history.list'),
          padding: const EdgeInsetsDirectional.all(8),
          itemCount: recs.length,
          itemBuilder: (context, i) {
            final r = recs[i];
            final cropAsync = ref
                .watch(cropRepositoryProvider)
                .getById(r.inputs.cropId);
            return Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 8),
              child: EarthyCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  leading: const Icon(Icons.bookmark),
                  title: FutureBuilder<Crop?>(
                    future: cropAsync,
                    builder: (_, snap) => Text(
                      snap.data == null
                          ? '...'
                          : _localizedCropName(snap.data!, code),
                    ),
                  ),
                  subtitle: Text(
                    SolarHijriFormatter.formatBilingual(
                      SolarHijriAdapter.fromGregorian(r.generatedAt),
                      code,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Aggregate stats
// ---------------------------------------------------------------------------

class _AggregateTab extends ConsumerWidget {
  const _AggregateTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final aggAsync = ref.watch(insightsAggregateProvider);

    return aggAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (a) {
        return ListView(
          key: const Key('insights.aggregate.list'),
          padding: const EdgeInsetsDirectional.all(16),
          children: [
            _StatCard(label: l10n.insightsTotalFarms, value: '${a.totalFarms}'),
            _StatCard(
              label: l10n.insightsTotalArea,
              value:
                  '${UnitFormatter.withUnit(a.totalAreaJerib, l10n.unitJerib, code)}  •  ${UnitFormatter.withUnit(AreaUnits.jeribToHectare(a.totalAreaJerib), l10n.unitHectare, code)}',
            ),
            _StatCard(label: l10n.insightsTotalPlans, value: '${a.totalPlans}'),
            _StatCard(
              label: l10n.insightsCumulativeUrea,
              value: UnitFormatter.withUnit(
                a.cumulativeUreaKg,
                l10n.unitKilogramShort,
                code,
              ),
            ),
            _StatCard(
              label: l10n.insightsCumulativeDap,
              value: UnitFormatter.withUnit(
                a.cumulativeDapKg,
                l10n.unitKilogramShort,
                code,
              ),
            ),
            _StatCard(
              label: l10n.insightsCumulativeOrganic,
              value: UnitFormatter.withUnit(
                a.cumulativeOrganicTons,
                l10n.unitTon,
                code,
                fractionDigits: 2,
              ),
            ),
            const SizedBox(height: 16),
            if (a.plansPerMonth.isNotEmpty)
              EarthyCard(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.insightsPlansOverTime,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: _PlansPerMonthChart(data: a.plansPerMonth),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 8),
      child: EarthyCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          title: Text(label),
          trailing: Text(value, style: Theme.of(context).textTheme.titleMedium),
        ),
      ),
    );
  }
}

class _PlansPerMonthChart extends StatelessWidget {
  const _PlansPerMonthChart({required this.data});
  final Map<String, int> data;

  @override
  Widget build(BuildContext context) {
    final keys = data.keys.toList()..sort();
    final spots = <FlSpot>[
      for (var i = 0; i < keys.length; i++)
        FlSpot(i.toDouble(), data[keys[i]]!.toDouble()),
    ];
    final c = context.earthy;
    return LineChart(
      LineChartData(
        lineBarsData: [
          LineChartBarData(spots: spots, barWidth: 3, color: c.field),
        ],
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(),
          topTitles: const AxisTitles(),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                final i = value.toInt();
                if (i < 0 || i >= keys.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsetsDirectional.only(top: 4),
                  child: Text(
                    keys[i],
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                );
              },
              reservedSize: 32,
            ),
          ),
        ),
        gridData: FlGridData(
          getDrawingHorizontalLine: (_) =>
              FlLine(color: c.paperLine, strokeWidth: 1, dashArray: [2, 3]),
          drawVerticalLine: false,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Province profile
// ---------------------------------------------------------------------------

class _ProvinceProfileTab extends ConsumerStatefulWidget {
  const _ProvinceProfileTab();
  @override
  ConsumerState<_ProvinceProfileTab> createState() =>
      _ProvinceProfileTabState();
}

class _ProvinceProfileTabState extends ConsumerState<_ProvinceProfileTab> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final provincesAsync = ref.watch(_provincesProvider);

    return provincesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (provinces) {
        return ListView(
          key: const Key('insights.province.list'),
          padding: const EdgeInsetsDirectional.all(16),
          children: [
            _ProvincePicker(
              provinces: provinces,
              value: _selected,
              onChanged: (id) => setState(() => _selected = id),
            ),
            const SizedBox(height: 16),
            if (_selected != null)
              FilledButton(
                key: const Key('insights.province.open'),
                onPressed: () =>
                    GoRouter.of(context).push('/insights/province/$_selected'),
                child: Text(l10n.insightsProvinceOpen),
              ),
          ],
        );
      },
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
      key: const Key('insights.province.picker'),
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

// ---------------------------------------------------------------------------
// Yield benchmark
// ---------------------------------------------------------------------------

class _YieldBenchmarkTab extends ConsumerWidget {
  const _YieldBenchmarkTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final rowsAsync = ref.watch(yieldBenchmarkRowsProvider);

    return rowsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (rows) {
        if (rows.isEmpty) {
          return Center(child: Text(l10n.insightsBenchmarkEmpty));
        }
        return ListView.builder(
          key: const Key('insights.benchmark.list'),
          padding: const EdgeInsetsDirectional.all(8),
          itemCount: rows.length,
          itemBuilder: (context, i) {
            final r = rows[i];
            final cropAsync = ref
                .watch(cropRepositoryProvider)
                .getById(r.cropId);
            String fmt(double? v) => v == null
                ? '—'
                : '${UnitFormatter.number(v, code, fractionDigits: 2)} ${l10n.unitTonsPerHectare}';
            return Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 8),
              child: EarthyCard(
                padding: EdgeInsets.zero,
                child: ListTile(
                  title: FutureBuilder<Crop?>(
                    future: cropAsync,
                    builder: (_, snap) => Text(
                      '${r.farm.name} · ${snap.data == null ? '...' : _localizedCropName(snap.data!, code)}',
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${l10n.recBenchmarkTarget}: ${fmt(r.targetYieldTPerHa)}',
                      ),
                      Text(
                        '${l10n.insightsActualYield}: ${fmt(r.actualTPerHa)}',
                      ),
                      Text(
                        '${l10n.recBenchmarkProvincial}: ${fmt(r.provincialAverageTPerHa)}',
                      ),
                      Text(
                        '${l10n.recBenchmarkNational}: ${fmt(r.nationalAverageTPerHa)}',
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

final _provincesProvider = FutureProvider<List<Province>>(
  (ref) => ref.watch(provinceRepositoryProvider).getAll(),
);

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
