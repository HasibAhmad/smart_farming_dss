// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'dart:async';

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
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/features/farms/farms_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Farm detail with four tabs (CLAUDE.md §4.3): Overview, Diary, Plans, Notes.
class FarmDetailScreen extends ConsumerWidget {
  const FarmDetailScreen({required this.farmId, this.initialTab, super.key});
  final int farmId;

  /// Deep-link hint to pre-select a tab. Accepts 'overview', 'diary',
  /// 'plans', 'notes'. Unrecognised values default to overview.
  final String? initialTab;

  static const _tabOrder = ['overview', 'diary', 'plans', 'notes'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final farmAsync = ref.watch(farmByIdProvider(farmId));

    return farmAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (farm) {
        if (farm == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(l10n.farmNotFound)),
          );
        }
        final initialIndex = _tabOrder.indexOf(initialTab ?? '');
        return DefaultTabController(
          length: 4,
          initialIndex: initialIndex < 0 ? 0 : initialIndex,
          child: Scaffold(
            appBar: AppBar(
              title: Text(farm.name),
              actions: [
                IconButton(
                  key: const Key('farm.edit'),
                  icon: const Icon(Icons.edit),
                  tooltip: l10n.farmEditTitle,
                  onPressed: () =>
                      GoRouter.of(context).push('/farms/${farm.id}/edit'),
                ),
              ],
              bottom: TabBar(
                key: const Key('farm.tabs'),
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                indicatorColor: context.earthy.field,
                labelColor: context.earthy.field,
                unselectedLabelColor: context.earthy.inkMute,
                dividerColor: context.earthy.paperLine,
                tabs: [
                  Tab(text: l10n.farmTabOverview),
                  Tab(text: l10n.farmTabDiary),
                  Tab(text: l10n.farmTabPlans),
                  Tab(text: l10n.farmTabNotes),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                _OverviewTab(farm: farm),
                _DiaryTab(farm: farm),
                _PlansTab(farm: farm),
                _NotesTab(farm: farm),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Overview tab
// ---------------------------------------------------------------------------

class _OverviewTab extends ConsumerWidget {
  const _OverviewTab({required this.farm});
  final Farm farm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final plansAsync = ref.watch(plansForFarmProvider(farm.id));
    final diaryAsync = ref.watch(diaryForFarmProvider(farm.id));
    final provinceAsync = ref.watch(_provinceByIdProvider(farm.provinceId));

    final areaJerib = UnitFormatter.withUnit(
      farm.areaJerib,
      l10n.unitJerib,
      code,
    );
    final areaHa = UnitFormatter.withUnit(
      AreaUnits.jeribToHectare(farm.areaJerib),
      l10n.unitHectare,
      code,
    );

    return ListView(
      key: const Key('farm.overview'),
      padding: const EdgeInsetsDirectional.all(16),
      children: [
        _OverviewRow(
          icon: Icons.location_on,
          label: l10n.plannerProvinceLabel,
          value: provinceAsync.when(
            loading: () => '...',
            error: (_, __) => '-',
            data: (p) => _provinceName(p, code) ?? '-',
          ),
        ),
        _OverviewRow(
          icon: Icons.crop_square,
          label: l10n.plannerAreaLabel,
          value: '$areaJerib  •  $areaHa',
        ),
        _OverviewRow(
          icon: Icons.thermostat,
          label: l10n.plannerClimateLabel,
          value: _climateLabel(
            farm.climateOverride ??
                provinceAsync.maybeWhen(
                  data: (p) => p?.defaultClimateZone,
                  orElse: () => null,
                ),
            l10n,
          ),
        ),
        _OverviewRow(
          icon: Icons.event_note,
          label: l10n.farmTabDiary,
          value: diaryAsync.maybeWhen(
            data: (d) => '${d.length}',
            orElse: () => '...',
          ),
        ),
        _OverviewRow(
          icon: Icons.bookmark,
          label: l10n.farmStatSavedPlans,
          value: plansAsync.maybeWhen(
            data: (p) => '${p.length}',
            orElse: () => '...',
          ),
        ),
        _OverviewRow(
          icon: Icons.bar_chart,
          label: l10n.farmStatAvgYield,
          value: _averageYieldLabel(diaryAsync, l10n, code),
        ),
        if (farm.notes != null && farm.notes!.isNotEmpty) ...[
          const SizedBox(height: 16),
          EarthyCard(
            padding: const EdgeInsetsDirectional.all(12),
            child: Text(farm.notes!),
          ),
        ],
      ],
    );
  }

  String _averageYieldLabel(
    AsyncValue<List<DiaryEntry>> diaryAsync,
    AppL10n l10n,
    String code,
  ) {
    return diaryAsync.maybeWhen(
      data: (entries) {
        final yields = entries
            .where((e) => e.actualYieldT != null)
            .map((e) => e.actualYieldT!)
            .toList();
        if (yields.isEmpty) return '-';
        final avg = yields.reduce((a, b) => a + b) / yields.length;
        return UnitFormatter.withUnit(
          avg,
          l10n.unitTon,
          code,
          fractionDigits: 2,
        );
      },
      orElse: () => '...',
    );
  }
}

class _OverviewRow extends StatelessWidget {
  const _OverviewRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: Icon(icon),
      title: Text(label),
      trailing: Text(value, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}

String _climateLabel(ClimateZone? z, AppL10n l10n) {
  if (z == null) return '-';
  switch (z) {
    case ClimateZone.cold:
      return l10n.plannerClimateCold;
    case ClimateZone.warm:
      return l10n.plannerClimateWarm;
    case ClimateZone.temperate:
      return l10n.plannerClimateTemperate;
  }
}

// ---------------------------------------------------------------------------
// Diary tab
// ---------------------------------------------------------------------------

class _DiaryTab extends ConsumerWidget {
  const _DiaryTab({required this.farm});
  final Farm farm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final diaryAsync = ref.watch(diaryForFarmProvider(farm.id));

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        key: const Key('diary.add'),
        onPressed: () =>
            GoRouter.of(context).push('/farms/${farm.id}/diary/new'),
        child: const Icon(Icons.add),
      ),
      body: diaryAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (entries) {
          if (entries.isEmpty) {
            return Center(child: Text(l10n.diaryEmpty));
          }
          return ListView.builder(
            key: const Key('diary.list'),
            padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 96),
            itemCount: entries.length,
            itemBuilder: (context, i) =>
                _DiaryRow(farm: farm, entry: entries[i]),
          );
        },
      ),
    );
  }
}

class _DiaryRow extends ConsumerWidget {
  const _DiaryRow({required this.farm, required this.entry});
  final Farm farm;
  final DiaryEntry entry;

  Future<void> _showLongPressMenu(BuildContext context, WidgetRef ref) async {
    final l10n = AppL10n.of(context);
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: Text(l10n.actionEdit),
              onTap: () => Navigator.pop(context, 'edit'),
            ),
            ListTile(
              leading: const Icon(Icons.copy_all),
              title: Text(l10n.actionDuplicate),
              onTap: () => Navigator.pop(context, 'duplicate'),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l10n.actionDelete),
              onTap: () => Navigator.pop(context, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    switch (action) {
      case 'edit':
        await GoRouter.of(
          context,
        ).push('/farms/${farm.id}/diary/${entry.id}/edit');
      case 'duplicate':
        await ref
            .read(diaryRepositoryProvider)
            .create(entry.copyWith(id: 0, plantedOn: DateTime.now()));
        invalidateFarm(ref, farm.id);
      case 'delete':
        await ref.read(diaryRepositoryProvider).delete(entry.id);
        invalidateFarm(ref, farm.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final cropAsync = ref.watch(_cropByIdProvider(entry.cropId));
    final plantedLabel = SolarHijriFormatter.formatBilingual(
      SolarHijriAdapter.fromGregorian(entry.plantedOn),
      code,
    );

    return EarthyCard(
      key: Key('diary.row.${entry.id}'),
      padding: EdgeInsets.zero,
      child: ListTile(
        leading: const Icon(Icons.event),
        title: cropAsync.when(
          loading: () => const Text('...'),
          error: (e, _) => Text('$e'),
          data: (c) => Text(c == null ? '-' : _localizedCropName(c, code)),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${l10n.diaryPlantedOnLabel}: $plantedLabel'),
            if (entry.actualYieldT case final yield?)
              Text(
                '${l10n.diaryActualYieldLabel}: ${UnitFormatter.withUnit(yield, l10n.unitTon, code, fractionDigits: 2)}',
              ),
            if (entry.notes != null && entry.notes!.isNotEmpty)
              Text(entry.notes!, maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
        onTap: () => GoRouter.of(
          context,
        ).push('/farms/${farm.id}/diary/${entry.id}/edit'),
        onLongPress: () => _showLongPressMenu(context, ref),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Plans tab
// ---------------------------------------------------------------------------

class _PlansTab extends ConsumerWidget {
  const _PlansTab({required this.farm});
  final Farm farm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final plansAsync = ref.watch(plansForFarmProvider(farm.id));

    return plansAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (plans) {
        if (plans.isEmpty) {
          return Center(child: Text(l10n.plansEmpty));
        }
        return ListView.builder(
          key: const Key('plans.list'),
          padding: const EdgeInsetsDirectional.all(8),
          itemCount: plans.length,
          itemBuilder: (context, i) {
            final p = plans[i];
            final cropAsync = ref.watch(_cropByIdProvider(p.inputs.cropId));
            return EarthyCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const Icon(Icons.bookmark),
                title: cropAsync.when(
                  loading: () => const Text('...'),
                  error: (e, _) => Text('$e'),
                  data: (c) =>
                      Text(c == null ? '-' : _localizedCropName(c, code)),
                ),
                subtitle: Text(
                  SolarHijriFormatter.formatBilingual(
                    SolarHijriAdapter.fromGregorian(p.generatedAt),
                    code,
                  ),
                ),
                onLongPress: () =>
                    _showPlanLongPressMenu(context, ref, p, farm.id),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showPlanLongPressMenu(
    BuildContext context,
    WidgetRef ref,
    Recommendation rec,
    int farmId,
  ) async {
    final l10n = AppL10n.of(context);
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l10n.actionDelete),
              onTap: () => Navigator.pop(context, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    if (action == 'delete') {
      // Plan id is stored on the row, not the snapshot. Until Phase 12
      // surfaces the row id on the Recommendation entity, snapshot-driven
      // deletion is brittle (matching by payload_json contents); show a
      // future-feature snackbar so users know.
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.actionFutureFeature)));
    }
  }
}

// ---------------------------------------------------------------------------
// Notes tab — auto-saving
// ---------------------------------------------------------------------------

class _NotesTab extends ConsumerStatefulWidget {
  const _NotesTab({required this.farm});
  final Farm farm;

  @override
  ConsumerState<_NotesTab> createState() => _NotesTabState();
}

class _NotesTabState extends ConsumerState<_NotesTab> {
  late final TextEditingController _ctrl;
  Timer? _debounce;
  bool _saving = false;
  String _lastSaved = '';

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.farm.notes ?? '')
      ..addListener(_onChanged);
    _lastSaved = widget.farm.notes ?? '';
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _ctrl
      ..removeListener(_onChanged)
      ..dispose();
    super.dispose();
  }

  void _onChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), _save);
  }

  Future<void> _save() async {
    if (!mounted) return;
    final value = _ctrl.text;
    if (value == _lastSaved) return;
    setState(() => _saving = true);
    try {
      final repo = ref.read(farmRepositoryProvider);
      final fresh = await repo.getById(widget.farm.id);
      if (fresh == null) return;
      await repo.update(
        fresh.copyWith(notes: value.trim().isEmpty ? null : value),
      );
      _lastSaved = value;
      invalidateFarm(ref, widget.farm.id);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.farmTabNotes,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const Spacer(),
              if (_saving)
                Text(
                  l10n.notesSaving,
                  key: const Key('notes.saving'),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: TextField(
              key: const Key('notes.field'),
              controller: _ctrl,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                hintText: l10n.notesHint,
                border: const OutlineInputBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

final _cropByIdProvider = FutureProvider.family<Crop?, int>(
  (ref, id) => ref.watch(cropRepositoryProvider).getById(id),
);

final _provinceByIdProvider = FutureProvider.family<Province?, int>(
  (ref, id) => ref.watch(provinceRepositoryProvider).getById(id),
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
