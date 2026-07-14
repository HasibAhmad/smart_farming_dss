// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/time_ring.dart';
import 'package:smart_farming_dss/core/i18n/digits_extension.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/features/today/today_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class PlantCarousel extends ConsumerWidget {
  const PlantCarousel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final asyncEntries = ref.watch(plantThisWeekProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.todayWhatToPlantThisWeek,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextButton(
                onPressed: () => GoRouter.of(context).go('/plan/now'),
                child: Text(l10n.todaySeeAll),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 196,
          child: asyncEntries.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Padding(padding: const EdgeInsets.all(16), child: Text('$e')),
            data: (entries) {
              if (entries.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(l10n.todayNoOpenWindows),
                );
              }
              return ListView.separated(
                key: const Key('today.plantThisWeek.list'),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
                itemCount: entries.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, i) => _PlantCard(entry: entries[i]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PlantCard extends StatelessWidget {
  const _PlantCard({required this.entry});
  final PlantNowEntry entry;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final urgent = entry.status == CalendarStatus.windowClosing;
    final daysLeft = entry.daysUntilSowCloses;
    final progress = (daysLeft != null && daysLeft > 0)
        ? (daysLeft / 60).clamp(0.0, 1.0)
        : 0.0;
    final cropName = _cropDisplayName(entry, localeCode);
    void openPlanner() =>
        GoRouter.of(context).push('/plan/fertilizer', extra: entry.crop.id);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: Key('plantCard.tap.${entry.crop.id}'),
        borderRadius: BorderRadius.circular(22),
        onTap: openPlanner,
        child: Container(
          width: 158,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: urgent ? c.clay : c.paperLine,
              width: urgent ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CropEmblem(canonicalEnglish: entry.crop.canonicalEnglish),
                  TimeRing(
                    progress: progress,
                    size: 42,
                    label: daysLeft == null ? '·' : context.fmtInt(daysLeft),
                    sub: l10n.todayDays,
                    color: urgent ? c.clay : c.field,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                cropName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                urgent ? l10n.todayClosingSoon : l10n.todayWindowOpen,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: urgent ? c.clayDeep : c.inkMute,
                ),
              ),
              const Spacer(),
              InkWell(
                key: Key('plantCard.plan.${entry.crop.id}'),
                borderRadius: BorderRadius.circular(10),
                onTap: openPlanner,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: c.field,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.plan,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward,
                        size: 14,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _cropDisplayName(PlantNowEntry e, String localeCode) {
    switch (localeCode) {
      case 'ps':
        return e.crop.canonicalPashto ?? e.crop.canonicalDari;
      case 'en':
        return e.crop.canonicalEnglish ?? e.crop.canonicalDari;
      case 'fa':
      default:
        return e.crop.canonicalDari;
    }
  }
}
