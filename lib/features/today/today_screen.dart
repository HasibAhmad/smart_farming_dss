// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/brand_logo.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/core/i18n/digits_extension.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/features/today/plant_carousel.dart';
import 'package:smart_farming_dss/features/today/seed_sample_farm.dart';
import 'package:smart_farming_dss/features/today/today_hero_card.dart';
import 'package:smart_farming_dss/features/today/today_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Today (home dashboard) — Phase 17C earthy redesign.
/// Layout per CLAUDE.md §4.1 + design bundle today.jsx:
/// 1. Hero card: farm name + province + 3-stat grid + season strip
/// 2. Quick actions row (clay primary / field-tint soft / paper)
/// 3. Plant-this-week carousel (horizontal scroll w/ emblems + TimeRing)
/// 4. Upcoming events (paper card with day-count badge + emblem)
/// 5. Tip of the day (clay-tint card with leaf backdrop)
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final activeFarmAsync = ref.watch(activeFarmProvider);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 12,
        toolbarHeight: 64,
        title: Row(
          children: [
            const BrandLogo(size: BrandLogoSize.appBar),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.appTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.15,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            tooltip: l10n.notificationsTitle,
            onPressed: () => GoRouter.of(context).push('/notifications'),
          ),
          IconButton(
            key: const Key('today.settings'),
            icon: const Icon(Icons.settings),
            tooltip: l10n.settingsTitle,
            onPressed: () => GoRouter.of(context).push('/settings'),
          ),
        ],
      ),
      body: activeFarmAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (farm) => farm == null
            ? const _NoFarmsEmptyState()
            : _LoadedToday(farm: farm),
      ),
    );
  }
}

class _NoFarmsEmptyState extends ConsumerWidget {
  const _NoFarmsEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(32, 24, 32, 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.agriculture, size: 96),
            const SizedBox(height: 16),
            Text(
              l10n.todayEmptyNoFarmsTitle,
              key: const Key('today.empty.title'),
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.todayEmptyNoFarmsBody,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              key: const Key('today.empty.cta'),
              onPressed: () => GoRouter.of(context).push('/farms/new'),
              icon: const Icon(Icons.add),
              label: Text(l10n.todayEmptyAddFirstFarmCta),
            ),
            if (kDebugMode) ...[
              const SizedBox(height: 8),
              TextButton(
                key: const Key('today.empty.seedDemo'),
                onPressed: () => seedSampleFarm(ref),
                child: Text(l10n.todayEmptySeedDemoFarm),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LoadedToday extends ConsumerWidget {
  const _LoadedToday({required this.farm});
  final Farm farm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      onRefresh: () async {
        ref
          ..invalidate(allFarmsProvider)
          ..invalidate(activeFarmProvider)
          ..invalidate(plantThisWeekProvider)
          ..invalidate(upcomingEventsProvider);
      },
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 24),
        children: [
          TodayHeroCard(farm: farm),
          const SizedBox(height: 14),
          const _QuickActionsRow(),
          const SizedBox(height: 16),
          const PlantCarousel(),
          const SizedBox(height: 16),
          const _UpcomingEventsBlock(),
          const SizedBox(height: 16),
          _RecentActivityBlock(farmId: farm.id),
          const SizedBox(height: 16),
          const _TipOfTheDayBlock(),
        ],
      ),
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  const _QuickActionsRow();

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    return Row(
      children: [
        Expanded(
          child: _QuickAction(
            icon: Icons.science,
            label: l10n.todayQuickNewPlan,
            background: c.clay,
            foreground: Colors.white,
            onPressed: () => GoRouter.of(context).go('/plan/fertilizer'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Consumer(
            builder: (context, ref, _) {
              final farm = ref
                  .watch(activeFarmProvider)
                  .maybeWhen(data: (f) => f, orElse: () => null);
              return _QuickAction(
                icon: Icons.edit_note,
                label: l10n.todayQuickLogActivity,
                background: c.fieldTint,
                foreground: c.fieldDeep,
                onPressed: farm == null
                    ? null
                    : () => GoRouter.of(
                        context,
                      ).push('/farms/${farm.id}/diary/new'),
              );
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _QuickAction(
            icon: Icons.add,
            label: l10n.todayQuickAddFarm,
            background: Colors.white,
            foreground: const Color(0xFF2A2418),
            border: c.paperLine,
            onPressed: () => GoRouter.of(context).push('/farms/new'),
          ),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    this.border,
    this.onPressed,
  });
  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;
  final Color? border;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(14),
            border: border != null ? Border.all(color: border!) : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: foreground),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UpcomingEventsBlock extends ConsumerWidget {
  const _UpcomingEventsBlock();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final asyncEvents = ref.watch(upcomingEventsProvider);
    return EarthyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.todayUpcomingEvents,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Icon(Icons.calendar_month, size: 18, color: c.inkMute),
            ],
          ),
          const SizedBox(height: 8),
          asyncEvents.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) =>
                Padding(padding: const EdgeInsets.all(16), child: Text('$e')),
            data: (events) {
              if (events.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(l10n.todayNoUpcoming),
                );
              }
              return Column(
                key: const Key('today.upcoming.list'),
                children: [
                  for (var i = 0; i < events.length; i++)
                    _UpcomingRow(event: events[i], showTopDivider: i > 0),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _UpcomingRow extends StatelessWidget {
  const _UpcomingRow({required this.event, required this.showTopDivider});
  final UpcomingEvent event;
  final bool showTopDivider;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final isHarvest = event.kind == UpcomingEventKind.harvest;
    final localeCode = Localizations.localeOf(context).languageCode;
    final cropName = _cropDisplayName(event.crop, localeCode);
    return Container(
      decoration: BoxDecoration(
        border: showTopDivider
            ? Border(top: BorderSide(color: c.paperLine))
            : null,
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 38,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: isHarvest ? c.wheatTint : c.fieldTint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Text(
                  context.fmtInt(event.daysAway),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isHarvest ? const Color(0xFF6B4920) : c.fieldDeep,
                    height: 1,
                  ),
                ),
                Text(
                  l10n.todayDays,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.04 * 9,
                    color: isHarvest ? const Color(0xFF6B4920) : c.fieldDeep,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          CropEmblem(canonicalEnglish: event.crop.canonicalEnglish, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$cropName · ${_kindLabel(event.kind, l10n)}',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  String _kindLabel(UpcomingEventKind kind, AppL10n l10n) {
    switch (kind) {
      case UpcomingEventKind.plantingWindowOpens:
        return l10n.todayWindowOpen;
      case UpcomingEventKind.plantingWindowCloses:
        return l10n.todayClosingSoon;
      case UpcomingEventKind.harvest:
        return l10n.todayHarvestInDays(event.daysAway);
    }
  }
}

class _TipOfTheDayBlock extends ConsumerWidget {
  const _TipOfTheDayBlock();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final asyncPrincipleId = ref.watch(tipOfTheDayProvider);
    final today = ref.watch(todayProvider);
    final text = asyncPrincipleId.maybeWhen(
      data: (id) => id == null
          ? _fallbackTipText(today.dayOfYear, l10n)
          : _principleTipText(id, l10n),
      orElse: () => _fallbackTipText(today.dayOfYear, l10n),
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.clayTint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE6C1A3)),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            top: -12,
            end: -12,
            child: Opacity(
              opacity: 0.18,
              child: Icon(Icons.eco, size: 80, color: c.clayDeep),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.tips_and_updates_outlined,
                    size: 16,
                    color: c.clayDeep,
                  ),
                  const SizedBox(width: 6),
                  EarthyTag(l10n.todayTipOfTheDay, variant: TagVariant.clay),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                text,
                key: const Key('today.tip'),
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                  color: c.clayDeep,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _principleTipText(int principleId, AppL10n l10n) {
  switch (principleId) {
    case 1:
      return l10n.rotPrinciple1;
    case 2:
      return l10n.rotPrinciple2;
    case 3:
      return l10n.rotPrinciple3;
    case 4:
      return l10n.rotPrinciple4;
    case 5:
      return l10n.rotPrinciple5;
    default:
      return l10n.tipRotateLegumes;
  }
}

String _fallbackTipText(int dayOfYear, AppL10n l10n) {
  switch (dayOfYear % 5) {
    case 0:
      return l10n.tipRotateLegumes;
    case 1:
      return l10n.tipObserveSoilColor;
    case 2:
      return l10n.tipMulchAgainstHeat;
    case 3:
      return l10n.tipDeepBeforeShallow;
    case 4:
      return l10n.tipDoNotPlantSameFamily;
    default:
      return l10n.tipRotateLegumes;
  }
}

String _cropDisplayName(Crop crop, String localeCode) {
  switch (localeCode) {
    case 'ps':
      return crop.canonicalPashto ?? crop.canonicalDari;
    case 'en':
      return crop.canonicalEnglish ?? crop.canonicalDari;
    case 'fa':
    default:
      return crop.canonicalDari;
  }
}

/// Recent diary entries for the active farm. Tapping any row jumps the
/// user to the Farm detail screen with the Diary tab pre-selected so
/// they can see everything they've logged.
class _RecentActivityBlock extends ConsumerWidget {
  const _RecentActivityBlock({required this.farmId});
  final int farmId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final code = Localizations.localeOf(context).languageCode;
    final async = ref.watch(recentDiaryEntriesProvider);
    return EarthyCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.todayRecentActivity,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Icon(Icons.edit_note, size: 18, color: c.inkMute),
            ],
          ),
          const SizedBox(height: 8),
          async.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) =>
                Padding(padding: const EdgeInsets.all(16), child: Text('$e')),
            data: (rows) {
              if (rows.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(l10n.todayRecentActivityEmpty),
                );
              }
              return Column(
                key: const Key('today.recent.list'),
                children: [
                  for (var i = 0; i < rows.length; i++)
                    InkWell(
                      onTap: () =>
                          GoRouter.of(context).push('/farms/$farmId?tab=diary'),
                      child: Container(
                        decoration: BoxDecoration(
                          border: i > 0
                              ? Border(top: BorderSide(color: c.paperLine))
                              : null,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            CropEmblem(
                              canonicalEnglish: rows[i].crop.canonicalEnglish,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.todayRecentActivityPlanted(
                                      _cropDisplayName(rows[i].crop, code),
                                    ),
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    _relativeDate(
                                      context,
                                      rows[i].entry.plantedOn,
                                    ),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: c.inkMute,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: c.inkMute,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  String _relativeDate(BuildContext context, DateTime when) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final then = DateTime(when.year, when.month, when.day);
    final days = today.difference(then).inDays;
    if (days <= 0) return 'today';
    if (days == 1) return 'yesterday';
    if (days < 7) return '${context.fmtInt(days)}d ago';
    if (days < 30) return '${context.fmtInt((days / 7).round())}w ago';
    return '${context.fmtInt((days / 30).round())}mo ago';
  }
}
