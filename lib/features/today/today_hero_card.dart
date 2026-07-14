// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/core/date/season.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/core/units/area_units.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/features/today/currently_growing_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Lookup for the active farm's province (name + climate). Returns null
/// when the province isn't found in the bundled DB (defensive only).
final _activeFarmProvinceProvider = FutureProvider<Province?>((ref) async {
  final farm = await ref.watch(activeFarmProvider.future);
  if (farm == null) return null;
  return ref.watch(provinceRepositoryProvider).getById(farm.provinceId);
});

/// Lookup for the active farm's soil type (simple class).
final _activeFarmSoilProvider = FutureProvider<SoilType?>((ref) async {
  final farm = await ref.watch(activeFarmProvider.future);
  if (farm == null) return null;
  final all = await ref.watch(soilRepositoryProvider).getAllSimpleTypes();
  for (final s in all) {
    if (s.id == farm.soilTypeId) return s;
  }
  return null;
});

class TodayHeroCard extends ConsumerWidget {
  const TodayHeroCard({required this.farm, super.key});
  final Farm farm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final today = ref.watch(todayProvider);
    final dateLabel = SolarHijriFormatter.formatBilingual(today, localeCode);
    final season = SeasonHelper.fromSolarHijriMonth(today.month);
    final farmsAsync = ref.watch(allFarmsProvider);
    final province = ref
        .watch(_activeFarmProvinceProvider)
        .maybeWhen(data: (p) => p, orElse: () => null);
    final soil = ref
        .watch(_activeFarmSoilProvider)
        .maybeWhen(data: (s) => s, orElse: () => null);
    final growing = ref
        .watch(currentlyGrowingProvider)
        .maybeWhen(data: (g) => g, orElse: () => null);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2F5D3A), Color(0xFF1F3F27), Color(0xFF1A3621)],
          stops: [0.0, 0.6, 1.0],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: DefaultTextStyle(
        style: const TextStyle(color: Color(0xFFF3EAD4)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.todayActiveFarmLabel.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    letterSpacing: 0.04 * 11,
                    color: Color(0xCCF3EAD4),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsetsDirectional.only(end: 6),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFD99A3A),
                      ),
                    ),
                    Text(
                      dateLabel,
                      key: const Key('today.dateLabel'),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xCCF3EAD4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        farm.name,
                        key: const Key('today.farmName'),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          height: 1.1,
                          color: Color(0xFFF3EAD4),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(top: 6),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.place,
                              size: 14,
                              color: Color(0xCCF3EAD4),
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                _provinceName(province, localeCode),
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xCCF3EAD4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                farmsAsync.maybeWhen(
                  data: (farms) => farms.length > 1
                      ? _SwitchFarmButton(farms: farms, current: farm)
                      : const SizedBox.shrink(),
                  orElse: () => const SizedBox.shrink(),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _StatsGrid(
              farm: farm,
              soil: soil,
              growing: growing,
              localeCode: localeCode,
            ),
            const SizedBox(height: 14),
            _SeasonStrip(season: season, l10n: l10n),
          ],
        ),
      ),
    );
  }

  String _provinceName(Province? p, String localeCode) {
    if (p == null) return '';
    switch (localeCode) {
      case 'ps':
        return p.namePashto ?? p.nameDari;
      case 'en':
        return p.nameEnglish ?? p.nameDari;
      case 'fa':
      default:
        return p.nameDari;
    }
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({
    required this.farm,
    required this.soil,
    required this.growing,
    required this.localeCode,
  });
  final Farm farm;
  final SoilType? soil;
  final CurrentlyGrowingEntry? growing;
  final String localeCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final areaJerib = UnitFormatter.number(farm.areaJerib, localeCode);
    final areaHa = UnitFormatter.number(
      AreaUnits.jeribToHectare(farm.areaJerib),
      localeCode,
    );
    return Row(
      children: [
        Expanded(
          child: _StatCell(
            label: l10n.todayAreaLabel,
            value: areaJerib,
            unit: l10n.unitJerib,
            sub: '$areaHa ${l10n.unitHectare}',
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCell(
            label: l10n.todaySoilLabel,
            value: _soilName(soil, localeCode),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatCell(
            label: l10n.todayNowGrowing,
            value: growing == null ? '—' : _cropName(growing!.crop, localeCode),
            sub: growing == null
                ? ''
                : '${UnitFormatter.integer(growing!.daysIn, localeCode)} ${l10n.todayDaysIn}',
          ),
        ),
      ],
    );
  }

  String _soilName(SoilType? s, String localeCode) {
    if (s == null) return '—';
    switch (localeCode) {
      case 'ps':
        return s.namePashto ?? s.nameDari;
      case 'en':
        return s.nameEnglish ?? s.nameDari;
      case 'fa':
      default:
        return s.nameDari;
    }
  }

  String _cropName(Crop c, String localeCode) {
    switch (localeCode) {
      case 'ps':
        return c.canonicalPashto ?? c.canonicalDari;
      case 'en':
        return c.canonicalEnglish ?? c.canonicalDari;
      case 'fa':
      default:
        return c.canonicalDari;
    }
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.label,
    required this.value,
    this.unit = '',
    this.sub = '',
  });
  final String label;
  final String value;
  final String unit;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
      decoration: BoxDecoration(
        color: const Color(0x0FFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x1AF3EAD4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xA6F3EAD4),
              letterSpacing: 0.06 * 9,
            ),
          ),
          const SizedBox(height: 4),
          RichText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFFF3EAD4),
                height: 1,
              ),
              children: [
                if (unit.isNotEmpty)
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Color(0xB3F3EAD4),
                    ),
                  ),
              ],
            ),
          ),
          if (sub.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                sub,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: Color(0xB3F3EAD4),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SeasonStrip extends StatelessWidget {
  const _SeasonStrip({required this.season, required this.l10n});
  final Season season;
  final AppL10n l10n;

  @override
  Widget build(BuildContext context) {
    final seasonLabel = switch (season) {
      Season.spring => l10n.seasonSpring,
      Season.summer => l10n.seasonSummer,
      Season.autumn => l10n.seasonAutumn,
      Season.winter => l10n.seasonWinter,
    };
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x1FF3EAD4)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0x22D99A3A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.wb_sunny,
              size: 24,
              color: Color(0xFFE8B860),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$seasonLabel · ${l10n.seasonSowingTag}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFFF3EAD4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwitchFarmButton extends ConsumerWidget {
  const _SwitchFarmButton({required this.farms, required this.current});
  final List<Farm> farms;
  final Farm current;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    return PopupMenuButton<int>(
      tooltip: l10n.todaySwitchFarm,
      initialValue: current.id,
      icon: const Icon(Icons.swap_horiz, color: Color(0xFFF3EAD4)),
      onSelected: (id) => ref.read(activeFarmControllerProvider).setActive(id),
      itemBuilder: (_) => [
        for (final f in farms) PopupMenuItem(value: f.id, child: Text(f.name)),
      ],
    );
  }
}
