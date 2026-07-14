// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_picker.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/features/farms/farms_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Add or edit a diary entry for a farm. Dates use the Solar Hijri picker
/// (CLAUDE.md §6.4) and are persisted as Gregorian DateTime.
class DiaryEntryEditScreen extends ConsumerStatefulWidget {
  const DiaryEntryEditScreen({required this.farmId, super.key, this.entryId});
  final int farmId;
  final int? entryId;

  bool get isNew => entryId == null;

  @override
  ConsumerState<DiaryEntryEditScreen> createState() =>
      _DiaryEntryEditScreenState();
}

class _DiaryEntryEditScreenState extends ConsumerState<DiaryEntryEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _yieldCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  int? _cropId;
  DateTime? _plantedOn;
  DateTime? _expectedHarvestOn;
  bool _seeded = false;
  bool _saving = false;

  @override
  void dispose() {
    _yieldCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _seedFromExisting(DiaryEntry e) {
    if (_seeded) return;
    _seeded = true;
    _cropId = e.cropId;
    _plantedOn = e.plantedOn;
    _expectedHarvestOn = e.expectedHarvestOn;
    _yieldCtrl.text = e.actualYieldT?.toString() ?? '';
    _notesCtrl.text = e.notes ?? '';
  }

  Future<void> _pickPlantedOn() async {
    final picked = await showSolarHijriDatePicker(
      context,
      initial: _plantedOn ?? DateTime.now(),
    );
    if (picked != null) setState(() => _plantedOn = picked);
  }

  Future<void> _pickExpectedHarvest() async {
    final picked = await showSolarHijriDatePicker(
      context,
      initial: _expectedHarvestOn ?? _plantedOn ?? DateTime.now(),
    );
    if (picked != null) setState(() => _expectedHarvestOn = picked);
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_cropId == null || _plantedOn == null) return;

    setState(() => _saving = true);
    final repo = ref.read(diaryRepositoryProvider);
    final l10n = AppL10n.of(context);

    try {
      final yieldVal = _yieldCtrl.text.trim().isEmpty
          ? null
          : double.tryParse(_yieldCtrl.text);
      final notes = _notesCtrl.text.trim().isEmpty
          ? null
          : _notesCtrl.text.trim();

      if (widget.isNew) {
        await repo.create(
          DiaryEntry(
            id: 0,
            farmId: widget.farmId,
            cropId: _cropId!,
            plantedOn: _plantedOn!,
            expectedHarvestOn: _expectedHarvestOn,
            actualYieldT: yieldVal,
            notes: notes,
          ),
        );
      } else {
        final existing = await repo.getById(widget.entryId!);
        if (existing == null) return;
        await repo.update(
          existing.copyWith(
            cropId: _cropId!,
            plantedOn: _plantedOn!,
            expectedHarvestOn: _expectedHarvestOn,
            actualYieldT: yieldVal,
            notes: notes,
          ),
        );
      }
      invalidateFarm(ref, widget.farmId);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.diarySaved)));
      GoRouter.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${l10n.diarySaveFailed}: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final cropsAsync = ref.watch(_allCropsProvider);

    if (!widget.isNew) {
      ref.watch(_diaryEntryByIdProvider(widget.entryId!)).whenData((e) {
        if (e != null) _seedFromExisting(e);
      });
    }

    String fmtDate(DateTime? dt) => dt == null
        ? l10n.diaryDatePickHint
        : SolarHijriFormatter.formatBilingual(
            SolarHijriAdapter.fromGregorian(dt),
            code,
          );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isNew ? l10n.diaryAddTitle : l10n.diaryEditTitle),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 32),
          children: [
            _SectionCard(
              caption: l10n.plannerCropLabel,
              child: cropsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (e, _) => Text('$e'),
                data: (crops) => DropdownButtonFormField<int>(
                  key: const Key('diary.crop'),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                  ),
                  initialValue: _cropId,
                  isExpanded: true,
                  items: crops
                      .map(
                        (c) => DropdownMenuItem(
                          value: c.id,
                          child: Text(_cropName(c, code)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _cropId = v),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.diaryPlantedOnLabel,
              child: InkWell(
                key: const Key('diary.plantedOn'),
                onTap: _pickPlantedOn,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.event, size: 18),
                      const SizedBox(width: 8),
                      Text(fmtDate(_plantedOn)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.diaryExpectedHarvestOnLabel,
              child: InkWell(
                key: const Key('diary.expectedHarvestOn'),
                onTap: _pickExpectedHarvest,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.agriculture, size: 18),
                      const SizedBox(width: 8),
                      Expanded(child: Text(fmtDate(_expectedHarvestOn))),
                      if (_expectedHarvestOn != null)
                        IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () =>
                              setState(() => _expectedHarvestOn = null),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: '${l10n.diaryActualYieldLabel} (${l10n.unitTon})',
              child: TextFormField(
                key: const Key('diary.actualYield'),
                controller: _yieldCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  helperText: l10n.diaryActualYieldHint,
                  border: InputBorder.none,
                  isDense: true,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final parsed = double.tryParse(v);
                  if (parsed == null || parsed < 0) {
                    return l10n.diaryYieldInvalid;
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 10),
            _SectionCard(
              caption: l10n.farmNotesLabel,
              child: TextFormField(
                key: const Key('diary.notes'),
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
              key: const Key('diary.save'),
              onPressed: _saving || _cropId == null || _plantedOn == null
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

String _cropName(Crop c, String code) {
  switch (code) {
    case 'ps':
      return c.canonicalPashto ?? c.canonicalDari;
    case 'en':
      return c.canonicalEnglish ?? c.canonicalDari;
    default:
      return c.canonicalDari;
  }
}

final _allCropsProvider = FutureProvider<List<Crop>>(
  (ref) => ref.watch(cropRepositoryProvider).getAll(),
);

final _diaryEntryByIdProvider = FutureProvider.family<DiaryEntry?, int>(
  (ref, id) => ref.watch(diaryRepositoryProvider).getById(id),
);
