// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/soil_picker_grid.dart';
import 'package:smart_farming_dss/core/units/area_units.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/features/farms/farms_providers.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Add (when [farmId] is null) or edit a farm. Saves to user-state DB and
/// pops back to the previous screen.
class FarmEditScreen extends ConsumerStatefulWidget {
  const FarmEditScreen({super.key, this.farmId});
  final int? farmId;

  bool get isNew => farmId == null;

  @override
  ConsumerState<FarmEditScreen> createState() => _FarmEditScreenState();
}

class _FarmEditScreenState extends ConsumerState<FarmEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _areaCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  int? _provinceId;
  int? _soilTypeId;
  ClimateZone? _climateOverride;
  bool _seeded = false;
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _areaCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _seedFromExisting(Farm f) {
    if (_seeded) return;
    _seeded = true;
    _nameCtrl.text = f.name;
    _areaCtrl.text = f.areaJerib.toString();
    _notesCtrl.text = f.notes ?? '';
    _provinceId = f.provinceId;
    _soilTypeId = f.soilTypeId;
    _climateOverride = f.climateOverride;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_provinceId == null || _soilTypeId == null) return;

    setState(() => _saving = true);
    final repo = ref.read(farmRepositoryProvider);
    final l10n = AppL10n.of(context);

    try {
      if (widget.isNew) {
        final created = await repo.create(
          Farm(
            id: 0,
            name: _nameCtrl.text.trim(),
            provinceId: _provinceId!,
            areaJerib: double.parse(_areaCtrl.text),
            soilTypeId: _soilTypeId!,
            createdAt: DateTime.now(),
            climateOverride: _climateOverride,
            notes: _notesCtrl.text.trim().isEmpty
                ? null
                : _notesCtrl.text.trim(),
          ),
        );
        // First farm becomes the active one automatically.
        final all = await repo.getAll();
        if (all.length == 1) {
          await ref.read(activeFarmControllerProvider).setActive(created.id);
        }
        invalidateFarm(ref, created.id);
      } else {
        final existing = await repo.getById(widget.farmId!);
        if (existing == null) return;
        await repo.update(
          existing.copyWith(
            name: _nameCtrl.text.trim(),
            provinceId: _provinceId!,
            areaJerib: double.parse(_areaCtrl.text),
            soilTypeId: _soilTypeId!,
            climateOverride: _climateOverride,
            notes: _notesCtrl.text.trim().isEmpty
                ? null
                : _notesCtrl.text.trim(),
          ),
        );
        invalidateFarm(ref, widget.farmId!);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.farmSaved)));
      GoRouter.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${l10n.farmSaveFailed}: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _confirmDelete() async {
    if (widget.farmId == null) return;
    final l10n = AppL10n.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.farmDeleteConfirmTitle),
        content: Text(l10n.farmDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.farmDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await ref.read(farmRepositoryProvider).delete(widget.farmId!);
    invalidateFarm(ref, widget.farmId!);
    if (!mounted) return;
    GoRouter.of(context).go('/farms');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final provincesAsync = ref.watch(_provincesProvider);
    final soilsAsync = ref.watch(_soilTypesProvider);

    if (!widget.isNew) {
      ref.watch(farmByIdProvider(widget.farmId!)).whenData((f) {
        if (f != null) _seedFromExisting(f);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isNew ? l10n.farmsAddCta : l10n.farmEditTitle),
        actions: [
          if (!widget.isNew)
            IconButton(
              key: const Key('farm.delete'),
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.farmDelete,
              onPressed: _confirmDelete,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 32),
          children: [
            _SectionCard(
              caption: l10n.farmNameLabel,
              child: TextFormField(
                key: const Key('farm.name'),
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                ),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l10n.farmRequired : null,
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.plannerProvinceLabel,
              child: provincesAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('$e'),
                data: (provinces) => _ProvincePicker(
                  provinces: provinces,
                  value: _provinceId,
                  onChanged: (p) {
                    setState(() {
                      _provinceId = p.id;
                      _climateOverride ??= p.defaultClimateZone;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.plannerAreaLabel,
              child: _AreaField(
                controller: _areaCtrl,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return l10n.farmRequired;
                  final parsed = double.tryParse(v);
                  if (parsed == null || parsed <= 0) {
                    return l10n.farmAreaInvalid;
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.soilPillCaption,
              child: soilsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('$e'),
                data: (soils) => SoilPickerGrid(
                  soils: soils,
                  value: _soilTypeId,
                  onChanged: (id) => setState(() => _soilTypeId = id),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.plannerClimateLabel,
              child: _ClimateOverridePicker(
                value: _climateOverride,
                onChanged: (z) => setState(() => _climateOverride = z),
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.farmNotesLabel,
              child: TextFormField(
                key: const Key('farm.notes'),
                controller: _notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              key: const Key('farm.save'),
              onPressed: _saving || _provinceId == null || _soilTypeId == null
                  ? null
                  : _save,
              icon: const Icon(Icons.save),
              label: Text(l10n.farmSave),
            ),
          ],
        ),
      ),
    );
  }
}

/// Wraps a single farm-edit input in an [EarthyCard] with an uppercase
/// mono caption above the control. Mirrors the Phase D planner pattern.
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

// ---------------------------------------------------------------------------
// Subwidgets
// ---------------------------------------------------------------------------

final _provincesProvider = FutureProvider<List<Province>>(
  (ref) => ref.watch(provinceRepositoryProvider).getAll(),
);

final _soilTypesProvider = FutureProvider<List<SoilType>>(
  (ref) => ref.watch(soilRepositoryProvider).getAllSimpleTypes(),
);

class _ProvincePicker extends StatelessWidget {
  const _ProvincePicker({
    required this.provinces,
    required this.value,
    required this.onChanged,
  });
  final List<Province> provinces;
  final int? value;
  final ValueChanged<Province> onChanged;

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
      key: const Key('farm.province'),
      decoration: InputDecoration(
        labelText: l10n.plannerProvinceLabel,
        border: const OutlineInputBorder(),
      ),
      initialValue: value,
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

class _ClimateOverridePicker extends StatelessWidget {
  const _ClimateOverridePicker({required this.value, required this.onChanged});
  final ClimateZone? value;
  final ValueChanged<ClimateZone?> onChanged;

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
          emptySelectionAllowed: true,
          onSelectionChanged: (s) => onChanged(s.isEmpty ? null : s.first),
        ),
      ],
    );
  }
}

class _AreaField extends StatefulWidget {
  const _AreaField({required this.controller, required this.validator});
  final TextEditingController controller;
  final FormFieldValidator<String> validator;

  @override
  State<_AreaField> createState() => _AreaFieldState();
}

class _AreaFieldState extends State<_AreaField> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final parsed = double.tryParse(widget.controller.text);
    final hectares = parsed == null
        ? ''
        : UnitFormatter.withUnit(
            AreaUnits.jeribToHectare(parsed),
            l10n.unitHectare,
            code,
          );
    return TextFormField(
      key: const Key('farm.area'),
      controller: widget.controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: '${l10n.plannerAreaLabel} (${l10n.unitJerib})',
        helperText: hectares.isEmpty ? null : '≈ $hectares',
        border: const OutlineInputBorder(),
      ),
      validator: widget.validator,
      onChanged: (_) => setState(() {}),
    );
  }
}
