// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/brand_logo.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/core/units/area_units.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/features/farms/last_farm_activity_provider.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// All farms the user has created.
class FarmsListScreen extends ConsumerWidget {
  const FarmsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final farmsAsync = ref.watch(allFarmsProvider);
    final activeFarmId = ref
        .watch(activeFarmProvider)
        .maybeWhen(data: (f) => f?.id, orElse: () => null);
    final code = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(
        title: farmsAsync.maybeWhen(
          data: (farms) => _AppBarTitle(farms: farms, localeCode: code),
          orElse: () => Text(l10n.farms),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('farms.add'),
        onPressed: () => GoRouter.of(context).push('/farms/new'),
        icon: const Icon(Icons.add),
        label: Text(l10n.farmsAddCta),
      ),
      body: farmsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (farms) {
          if (farms.isEmpty) return const _FarmsEmpty();
          return ListView.builder(
            key: const Key('farms.list'),
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 96),
            itemCount: farms.length,
            itemBuilder: (context, i) =>
                _FarmHeroCard(farm: farms[i], activeFarmId: activeFarmId),
          );
        },
      ),
    );
  }
}

class _AppBarTitle extends StatelessWidget {
  const _AppBarTitle({required this.farms, required this.localeCode});
  final List<Farm> farms;
  final String localeCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final totalJerib = farms.fold<double>(0, (sum, f) => sum + f.areaJerib);
    final totalLabel = UnitFormatter.number(totalJerib, localeCode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(l10n.farms),
        if (farms.isNotEmpty)
          Text(
            l10n.farmsListSubtitle(farms.length, totalLabel),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              color: c.inkMute,
            ),
          ),
      ],
    );
  }
}

class _FarmsEmpty extends StatelessWidget {
  const _FarmsEmpty();

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    return Center(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const BrandLogo(),
            const SizedBox(height: 16),
            const EarthyTag('Get started'),
            const SizedBox(height: 12),
            Text(
              l10n.farmsEmptyTitle,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.farmsEmptyBody,
              textAlign: TextAlign.center,
              style: TextStyle(color: c.inkSoft),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              key: const Key('farms.empty.cta'),
              onPressed: () => GoRouter.of(context).push('/farms/new'),
              icon: const Icon(Icons.add),
              label: Text(l10n.farmsAddFirstCta),
            ),
          ],
        ),
      ),
    );
  }
}

class _FarmHeroCard extends ConsumerWidget {
  const _FarmHeroCard({required this.farm, required this.activeFarmId});
  final Farm farm;
  final int? activeFarmId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final isActive = activeFarmId == farm.id;
    final lastEntryAsync = ref.watch(lastFarmActivityProvider(farm.id));
    final provinceAsync = ref
        .watch(provinceRepositoryProvider)
        .getById(farm.provinceId);
    final soilAsync = ref
        .watch(soilRepositoryProvider)
        .getSimpleTypeById(farm.soilTypeId);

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

    return Padding(
      key: Key('farms.card.${farm.id}'),
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isActive ? c.field : c.paperLine,
            width: isActive ? 2 : 1,
          ),
        ),
        child: InkWell(
          onTap: () => GoRouter.of(context).push('/farms/${farm.id}'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Banner
              Container(
                height: 68,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [c.fieldTint, c.paperDeep],
                  ),
                ),
                alignment: AlignmentDirectional.topStart,
                padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 0),
                child: isActive ? EarthyTag(l10n.farmActiveBadge) : null,
              ),
              // Body
              Padding(
                padding: const EdgeInsetsDirectional.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            farm.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Icon(Icons.more_vert, size: 18, color: c.inkMute),
                      ],
                    ),
                    const SizedBox(height: 6),
                    FutureBuilder<Province?>(
                      future: provinceAsync,
                      builder: (_, provSnap) => FutureBuilder<SoilType?>(
                        future: soilAsync,
                        builder: (_, soilSnap) => _MetaRow(
                          provinceLabel:
                              _localizedProvinceName(provSnap.data, code) ??
                              '—',
                          areaJerib: areaJerib,
                          areaHa: areaHa,
                          soilLabel: _localizedSoilName(soilSnap.data, code),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _LastActivityLine(asyncEntry: lastEntryAsync),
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

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.provinceLabel,
    required this.areaJerib,
    required this.areaHa,
    required this.soilLabel,
  });
  final String provinceLabel;
  final String areaJerib;
  final String areaHa;
  final String? soilLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final style = TextStyle(fontSize: 12, color: c.inkSoft);
    final dot = Text('·', style: style);
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.place_outlined, size: 14, color: c.inkSoft),
            const SizedBox(width: 4),
            Text(provinceLabel, style: style),
          ],
        ),
        dot,
        Text(areaJerib, style: style),
        dot,
        Text(areaHa, style: style),
        if (soilLabel != null) ...[dot, Text(soilLabel!, style: style)],
      ],
    );
  }
}

class _LastActivityLine extends StatelessWidget {
  const _LastActivityLine({required this.asyncEntry});
  final AsyncValue<DiaryEntry?> asyncEntry;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final text = asyncEntry.maybeWhen(
      data: (entry) {
        if (entry == null) return l10n.farmLastActivityNone;
        final relative = _relativeLabel(entry.plantedOn, context);
        return '${l10n.farmLastActivity}: $relative';
      },
      orElse: () => '${l10n.farmLastActivity}: …',
    );
    return Text(text, style: TextStyle(fontSize: 11, color: c.inkMute));
  }
}

String _relativeLabel(DateTime when, BuildContext ctx) {
  final l10n = AppL10n.of(ctx);
  final delta = DateTime.now().difference(when);
  if (delta.inDays >= 7) {
    final w = (delta.inDays / 7).floor();
    return l10n.farmLastActivityRelative('${w}w');
  }
  if (delta.inDays > 0) {
    return l10n.farmLastActivityRelative('${delta.inDays}d');
  }
  return l10n.farmLastActivityRelative(l10n.dateTodayLabel.toLowerCase());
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

String? _localizedSoilName(SoilType? s, String code) {
  if (s == null) return null;
  switch (code) {
    case 'ps':
      return s.namePashto ?? s.nameDari;
    case 'en':
      return s.nameEnglish ?? s.nameDari;
    default:
      return s.nameDari;
  }
}
