// Long lines stem from chained l10n calls inside string interpolations and
// async-callback chains that don't refactor cleanly without obscuring intent.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/soil_picker_grid.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/core/units/area_units.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/features/plan/fertilizer_planner/fertilizer_planner_state.dart';
import 'package:smart_farming_dss/features/plan/fertilizer_planner/recommendation_card.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

final _allCropsProvider = FutureProvider<List<Crop>>(
  (ref) => ref.watch(cropRepositoryProvider).getAll(),
);

final _allProvincesProvider = FutureProvider<List<Province>>(
  (ref) => ref.watch(provinceRepositoryProvider).getAll(),
);

final _allSoilTypesProvider = FutureProvider<List<SoilType>>(
  (ref) => ref.watch(soilRepositoryProvider).getAllSimpleTypes(),
);

class FertilizerPlannerScreen extends ConsumerStatefulWidget {
  const FertilizerPlannerScreen({super.key, this.initialCropId});

  /// When the user opens the planner from another screen (e.g. "What
  /// to Plant Now"), the source crop is forwarded via `go_router`
  /// `extra` and applied after the active-farm seed so it wins.
  final int? initialCropId;

  @override
  ConsumerState<FertilizerPlannerScreen> createState() =>
      _FertilizerPlannerScreenState();
}

class _FertilizerPlannerScreenState
    extends ConsumerState<FertilizerPlannerScreen> {
  bool _seeded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final state = ref.watch(plannerControllerProvider);

    // One-shot seed from active farm so the form opens with sensible
    // defaults when the user came from the Today screen.
    if (!_seeded) {
      _seeded = true;
      final initialCropId = widget.initialCropId;
      final notifier = ref.read(plannerControllerProvider.notifier);
      ref.read(activeFarmProvider).whenData((farm) async {
        if (farm == null) return;
        final provinces = await ref.read(_allProvincesProvider.future);
        final province = provinces.firstWhere(
          (p) => p.id == farm.provinceId,
          orElse: () => provinces.first,
        );
        notifier.seedFromFarm(farm, province.defaultClimateZone);
        // Re-apply after async seedFromFarm so crop forwarded from
        // Plant Now wins over the farm's default crop.
        if (initialCropId != null) {
          notifier.update((f) => f.cropId = initialCropId);
        }
      });
      // Also apply synchronously so the crop is set even when the
      // active farm is still loading or absent.
      if (initialCropId != null) {
        notifier.update((f) => f.cropId = initialCropId);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.plannerTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 32),
        children: [
          const _PlannerForm(),
          const SizedBox(height: 16),
          if (state is PlannerGenerating)
            const Center(
              child: Padding(
                padding: EdgeInsetsDirectional.all(24),
                child: CircularProgressIndicator(),
              ),
            )
          else if (state is PlannerError)
            Card(
              color: Theme.of(context).colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Text(state.message),
              ),
            )
          else if (state is PlannerResult)
            RecommendationCard(
              recommendation: state.recommendation,
              savedRowId: state.savedRowId,
              onSave: () async {
                final code = ref.read(localeProvider).languageCode;
                final id = await ref
                    .read(plannerControllerProvider.notifier)
                    .save(language: code);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      id == null ? l10n.plannerSaveFailed : l10n.plannerSaved,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Form
// ---------------------------------------------------------------------------

class _PlannerForm extends ConsumerWidget {
  const _PlannerForm();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final controller = ref.watch(plannerControllerProvider.notifier);
    // Watch state so the form rebuilds after seedFromFarm / generate.
    ref.watch(plannerControllerProvider);
    final form = controller.form;

    final cropsAsync = ref.watch(_allCropsProvider);
    final provincesAsync = ref.watch(_allProvincesProvider);
    final soilsAsync = ref.watch(_allSoilTypesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Crop picker
        _SectionCard(
          caption: l10n.plannerCropLabel,
          child: cropsAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (crops) => _CropPicker(
              key: const Key('planner.cropPicker'),
              label: l10n.plannerCropLabel,
              crops: crops,
              value: form.cropId,
              onChanged: (id) => controller.update((f) => f.cropId = id),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Area
        _SectionCard(
          caption: l10n.plannerAreaLabel,
          child: _AreaField(
            key: const Key('planner.areaField'),
            initialJerib: form.areaJerib,
            onChanged: (v) => controller.update((f) => f.areaJerib = v),
          ),
        ),
        const SizedBox(height: 10),
        // Province
        _SectionCard(
          caption: l10n.plannerProvinceLabel,
          child: provincesAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (provinces) => _ProvincePicker(
              key: const Key('planner.provincePicker'),
              label: l10n.plannerProvinceLabel,
              provinces: provinces,
              provinceId: form.provinceId,
              onChanged: (p) {
                controller.update((f) {
                  f
                    ..provinceId = p.id
                    ..climateZone ??= p.defaultClimateZone;
                });
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Climate
        _SectionCard(
          caption: l10n.plannerClimateLabel,
          child: _ClimateSegmented(
            value: form.climateZone,
            onChanged: (z) => controller.update((f) => f.climateZone = z),
          ),
        ),
        const SizedBox(height: 10),
        // Soil — visual chip grid (Phase 17D)
        _SectionCard(
          caption: l10n.plannerSoilLabel,
          child: soilsAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (soils) => SoilPickerGrid(
              key: const Key('planner.soilPicker'),
              soils: soils,
              value: form.soilSimpleId,
              onChanged: (id) => controller.update((f) => f.soilSimpleId = id),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Previous crop
        _SectionCard(
          caption: l10n.plannerPreviousCropLabel,
          child: cropsAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (e, _) => Text('$e'),
            data: (crops) => _CropPicker(
              key: const Key('planner.previousCropPicker'),
              label: l10n.plannerPreviousCropLabel,
              crops: crops,
              value: form.previousCropId,
              onChanged: (id) =>
                  controller.update((f) => f.previousCropId = id),
              allowNone: true,
              noneLabel: l10n.plannerPreviousCropNone,
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Yield goal
        _SectionCard(
          caption: l10n.plannerYieldGoalLabel,
          child: _YieldGoalSlider(
            value: form.yieldGoal,
            onChanged: (g) => controller.update((f) => f.yieldGoal = g),
          ),
        ),
        const SizedBox(height: 16),
        if (controller.validationErrors.isNotEmpty)
          _ValidationErrorList(errors: controller.validationErrors, l10n: l10n),
        FilledButton.icon(
          key: const Key('planner.generate'),
          onPressed: controller.attemptGenerate,
          icon: const Icon(Icons.calculate),
          label: Text(l10n.plannerGenerate),
        ),
      ],
    );
  }
}

/// Wraps a single planner input in an `EarthyCard` with a small uppercase
/// mono caption above the control.
class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.caption, required this.child});
  final String caption;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return EarthyCard(
      padding: const EdgeInsetsDirectional.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            caption.toUpperCase(),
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
    );
  }
}

class _CropPicker extends StatelessWidget {
  const _CropPicker({
    required this.label,
    required this.crops,
    required this.value,
    required this.onChanged,
    super.key,
    this.allowNone = false,
    this.noneLabel,
  });

  final String label;
  final List<Crop> crops;
  final int? value;
  final ValueChanged<int?> onChanged;
  final bool allowNone;
  final String? noneLabel;

  @override
  Widget build(BuildContext context) {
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

    return DropdownButtonFormField<int?>(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      initialValue: value,
      isExpanded: true,
      items: [
        if (allowNone) DropdownMenuItem(child: Text(noneLabel ?? '—')),
        ...crops.map(
          (c) => DropdownMenuItem(
            value: c.id,
            child: Text(
              c.scientificName == null
                  ? name(c)
                  : '${name(c)}  ·  ${c.scientificName}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}

class _AreaField extends StatefulWidget {
  const _AreaField({
    required this.initialJerib,
    required this.onChanged,
    super.key,
  });
  final double? initialJerib;
  final ValueChanged<double?> onChanged;

  @override
  State<_AreaField> createState() => _AreaFieldState();
}

class _AreaFieldState extends State<_AreaField> {
  late TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(
      text: widget.initialJerib == null ? '' : widget.initialJerib!.toString(),
    );
  }

  @override
  void didUpdateWidget(covariant _AreaField old) {
    super.didUpdateWidget(old);
    if (widget.initialJerib != old.initialJerib) {
      _ctrl.text = widget.initialJerib?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final parsed = double.tryParse(_ctrl.text);
    final hectares = parsed == null
        ? ''
        : UnitFormatter.withUnit(
            AreaUnits.jeribToHectare(parsed),
            l10n.unitHectare,
            code,
          );
    return TextField(
      controller: _ctrl,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: '${l10n.plannerAreaLabel} (${l10n.unitJerib})',
        helperText: hectares.isEmpty ? null : '≈ $hectares',
        border: const OutlineInputBorder(),
      ),
      onChanged: (s) {
        widget.onChanged(double.tryParse(s));
        setState(() {}); // refresh helperText
      },
    );
  }
}

class _ProvincePicker extends StatelessWidget {
  const _ProvincePicker({
    required this.label,
    required this.provinces,
    required this.provinceId,
    required this.onChanged,
    super.key,
  });

  final String label;
  final List<Province> provinces;
  final int? provinceId;
  final ValueChanged<Province> onChanged;

  @override
  Widget build(BuildContext context) {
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
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      initialValue: provinceId,
      isExpanded: true,
      items: provinces
          .map((p) => DropdownMenuItem(value: p.id, child: Text(name(p))))
          .toList(),
      onChanged: (id) {
        if (id == null) return;
        onChanged(provinces.firstWhere((p) => p.id == id));
      },
    );
  }
}

class _ClimateSegmented extends StatelessWidget {
  const _ClimateSegmented({required this.value, required this.onChanged});
  final ClimateZone? value;
  final ValueChanged<ClimateZone> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.plannerClimateLabel,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 4),
        SegmentedButton<ClimateZone>(
          segments: [
            ButtonSegment(
              value: ClimateZone.cold,
              label: Text(l10n.plannerClimateCold),
            ),
            ButtonSegment(
              value: ClimateZone.temperate,
              label: Text(l10n.plannerClimateTemperate),
            ),
            ButtonSegment(
              value: ClimateZone.warm,
              label: Text(l10n.plannerClimateWarm),
            ),
          ],
          selected: value == null ? const {} : {value!},
          // Climate is required. Permit empty only at initial render
          // (so the SegmentedButton constructor doesn't assert);
          // once the user picks a zone the segmented button locks
          // to that value and can't be deselected by tapping again.
          emptySelectionAllowed: value == null,
          onSelectionChanged: (s) {
            if (s.isEmpty) return;
            onChanged(s.first);
          },
        ),
      ],
    );
  }
}

class _YieldGoalSlider extends StatelessWidget {
  const _YieldGoalSlider({required this.value, required this.onChanged});
  final YieldGoal value;
  final ValueChanged<YieldGoal> onChanged;

  static const _order = [
    YieldGoal.low,
    YieldGoal.provincialAverage,
    YieldGoal.plus20,
    YieldGoal.plus40,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final index = _order.indexOf(value);
    String label(YieldGoal g) {
      switch (g) {
        case YieldGoal.low:
          return l10n.plannerYieldGoalLow;
        case YieldGoal.provincialAverage:
          return l10n.plannerYieldGoalAverage;
        case YieldGoal.plus20:
          return l10n.plannerYieldGoalPlus20;
        case YieldGoal.plus40:
          return l10n.plannerYieldGoalPlus40;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${l10n.plannerYieldGoalLabel}: ${label(value)}',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        Slider(
          value: index.toDouble(),
          max: (_order.length - 1).toDouble(),
          divisions: _order.length - 1,
          label: label(value),
          onChanged: (v) => onChanged(_order[v.round()]),
        ),
      ],
    );
  }
}

/// Phase 16.3 — Renders the per-field error list above the Generate
/// button so the user sees exactly which inputs are still missing.
class _ValidationErrorList extends StatelessWidget {
  const _ValidationErrorList({required this.errors, required this.l10n});

  final Set<MissingField> errors;
  final AppL10n l10n;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;
    String label(MissingField f) {
      switch (f) {
        case MissingField.crop:
          return l10n.plannerMissingCrop;
        case MissingField.area:
          return l10n.plannerMissingArea;
        case MissingField.climate:
          return l10n.plannerMissingClimate;
      }
    }

    return Padding(
      key: const Key('planner.validationErrors'),
      padding: const EdgeInsetsDirectional.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final f in errors)
            Row(
              children: [
                Icon(Icons.error_outline, size: 16, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    label(f),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: color),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
