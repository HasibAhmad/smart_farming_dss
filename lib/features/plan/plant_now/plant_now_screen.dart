// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/month_strip.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/core/i18n/digits_extension.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/features/today/today_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// "What to plant now" — every crop whose sowing window is currently open
/// per [plantThisWeekProvider]. Tapping a row pre-fills the Fertilizer
/// Planner with that crop and routes to it.
class PlantNowScreen extends ConsumerWidget {
  const PlantNowScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final asyncEntries = ref.watch(plantThisWeekProvider);
    final today = ref.watch(todayProvider);
    final code = Localizations.localeOf(context).languageCode;

    String name(Crop crop) {
      switch (code) {
        case 'ps':
          return crop.canonicalPashto ?? crop.canonicalDari;
        case 'en':
          return crop.canonicalEnglish ?? crop.canonicalDari;
        default:
          return crop.canonicalDari;
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.plantNowTitle)),
      body: asyncEntries.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (entries) {
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              EarthyCard(
                padding: const EdgeInsetsDirectional.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.plantNowMonthHeader('${today.year}'),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.6,
                        color: c.inkMute,
                      ),
                    ),
                    const SizedBox(height: 8),
                    MonthStrip(currentMonth: today.month),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              if (entries.isEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.all(24),
                  child: Center(child: Text(l10n.plantNowEmpty)),
                )
              else ...[
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 8),
                  child: Text(
                    l10n.plantNowOpenWindowsCount(
                      context.fmtInt(entries.length),
                    ),
                    style: TextStyle(fontSize: 12, color: c.inkMute),
                  ),
                ),
                Column(
                  key: const Key('plantNow.list'),
                  children: [
                    for (var i = 0; i < entries.length; i++)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 10),
                        child: _PlantNowTile(
                          rank: i + 1,
                          cropName: name(entries[i].crop),
                          cropEnglish: entries[i].crop.canonicalEnglish,
                          cropId: entries[i].crop.id,
                          urgent:
                              entries[i].status == CalendarStatus.windowClosing,
                          daysUntilClose: entries[i].daysUntilSowCloses,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _PlantNowTile extends StatelessWidget {
  const _PlantNowTile({
    required this.rank,
    required this.cropName,
    required this.cropEnglish,
    required this.cropId,
    required this.urgent,
    required this.daysUntilClose,
  });
  final int rank;
  final String cropName;
  final String? cropEnglish;
  final int cropId;
  final bool urgent;
  final int? daysUntilClose;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final dot = urgent ? c.clay : c.field;
    final progress = daysUntilClose == null
        ? 0.5
        : (daysUntilClose! / 120).clamp(0.0, 1.0);
    final daysLine = daysUntilClose == null
        ? l10n.todaySowingOpenNow
        : l10n.todaySowClosesInDays(daysUntilClose!.abs());

    return EarthyCard(
      padding: const EdgeInsetsDirectional.all(12),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '$rank',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: c.inkMute,
              ),
            ),
          ),
          const SizedBox(width: 8),
          CropEmblem(canonicalEnglish: cropEnglish),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        cropName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: dot,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  daysLine,
                  style: TextStyle(fontSize: 11, color: c.inkMute),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 4,
                    backgroundColor: c.paperLine,
                    color: dot,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.icon(
            onPressed: () =>
                GoRouter.of(context).push('/plan/fertilizer', extra: cropId),
            style: FilledButton.styleFrom(
              backgroundColor: c.field,
              foregroundColor: Colors.white,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              textStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            icon: const Icon(Icons.arrow_forward, size: 14),
            label: Text(l10n.plantNowOpenPlanner),
          ),
        ],
      ),
    );
  }
}
