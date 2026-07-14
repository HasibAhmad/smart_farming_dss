// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_chip.dart';
import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/i18n/digits_extension.dart';
import 'package:smart_farming_dss/domain/entities/notification_log_entry.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Shows the history of notifications the scheduler has queued for the
/// active farm (CLAUDE.md §4.6 / §7.1). Reads from `notifications_log` and
/// groups entries by `scheduledFor` recency: Today / This week / Earlier
/// (Phase 17H).
class NotificationsCenterScreen extends ConsumerWidget {
  const NotificationsCenterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final c = context.earthy;
    final asyncEntries = ref.watch(_logProvider);

    return Scaffold(
      appBar: AppBar(
        title: asyncEntries.maybeWhen(
          data: (entries) {
            final unread = entries
                .where((e) => e.firedAt == null && e.dismissedAt == null)
                .length;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${context.fmtInt(unread)} NEW · ${context.fmtInt(entries.length)} TOTAL',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                    color: c.inkMute,
                  ),
                ),
                Text(l10n.notificationsTitle),
              ],
            );
          },
          orElse: () => Text(l10n.notificationsTitle),
        ),
        actions: [
          IconButton(
            key: const Key('notifications.clear'),
            icon: const Icon(Icons.delete_sweep),
            tooltip: l10n.notificationsClear,
            onPressed: () async {
              await ref.read(notificationsRepositoryProvider).deleteAll();
              ref.invalidate(_logProvider);
            },
          ),
        ],
      ),
      body: asyncEntries.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (entries) {
          if (entries.isEmpty) {
            return Center(child: Text(l10n.notificationsEmpty));
          }
          final groups = _groupByRecency(entries, l10n);
          return ListView(
            key: const Key('notifications.list'),
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 16),
            children: [
              for (final g in groups) _GroupCard(group: g, code: code),
            ],
          );
        },
      ),
    );
  }
}

class _NotificationGroup {
  const _NotificationGroup({required this.label, required this.entries});
  final String label;
  final List<NotificationLogEntry> entries;
}

List<_NotificationGroup> _groupByRecency(
  List<NotificationLogEntry> entries,
  AppL10n l10n,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final weekStart = today.subtract(const Duration(days: 7));

  final upcomingList = <NotificationLogEntry>[];
  final todayList = <NotificationLogEntry>[];
  final weekList = <NotificationLogEntry>[];
  final earlierList = <NotificationLogEntry>[];
  for (final e in entries) {
    final s = DateTime(
      e.scheduledFor.year,
      e.scheduledFor.month,
      e.scheduledFor.day,
    );
    if (s.isAfter(today)) {
      upcomingList.add(e);
    } else if (s.isAtSameMomentAs(today)) {
      todayList.add(e);
    } else if (s.isAfter(weekStart) || s.isAtSameMomentAs(weekStart)) {
      weekList.add(e);
    } else {
      earlierList.add(e);
    }
  }
  // Upcoming sorted soonest-first; the others stay in the repository's
  // newest-first order.
  upcomingList.sort((a, b) => a.scheduledFor.compareTo(b.scheduledFor));
  return [
    if (upcomingList.isNotEmpty)
      _NotificationGroup(
        label: l10n.notificationsGroupUpcoming,
        entries: upcomingList,
      ),
    if (todayList.isNotEmpty)
      _NotificationGroup(
        label: l10n.notificationsGroupToday,
        entries: todayList,
      ),
    if (weekList.isNotEmpty)
      _NotificationGroup(
        label: l10n.notificationsGroupThisWeek,
        entries: weekList,
      ),
    if (earlierList.isNotEmpty)
      _NotificationGroup(
        label: l10n.notificationsGroupEarlier,
        entries: earlierList,
      ),
  ];
}

/// Builds a short relative-time chip ("today", "in 12d", "3d ago") so the
/// user can tell future-scheduled reminders apart from delivered ones
/// without reading the calendar date. Counts are pre-localized so Dari /
/// Pashto see Eastern Arabic-Indic digits.
({String label, ChipTone tone}) _relativeChip(
  BuildContext context,
  DateTime scheduledFor,
  AppL10n l10n,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final scheduled = DateTime(
    scheduledFor.year,
    scheduledFor.month,
    scheduledFor.day,
  );
  final days = scheduled.difference(today).inDays;
  if (days == 0) {
    return (label: l10n.notificationsRelativeToday, tone: ChipTone.field);
  }
  if (days < 0) {
    return (
      label: l10n.notificationsRelativeAgoDays(context.fmtInt(-days)),
      tone: ChipTone.neutral,
    );
  }
  if (days < 7) {
    return (
      label: l10n.notificationsRelativeInDays(context.fmtInt(days)),
      tone: ChipTone.wheat,
    );
  }
  if (days < 56) {
    return (
      label: l10n.notificationsRelativeInWeeks(
        context.fmtInt((days / 7).round()),
      ),
      tone: ChipTone.sky,
    );
  }
  return (
    label: l10n.notificationsRelativeInMonths(
      context.fmtInt((days / 30).round()),
    ),
    tone: ChipTone.sky,
  );
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({required this.group, required this.code});
  final _NotificationGroup group;
  final String code;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 6),
            child: Text(
              group.label.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                color: c.inkMute,
              ),
            ),
          ),
          EarthyCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < group.entries.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: c.paperLine),
                  _NotificationRow(entry: group.entries[i], code: code),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.entry, required this.code});
  final NotificationLogEntry entry;
  final String code;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final l10n = AppL10n.of(context);
    final scheduledLabel = SolarHijriFormatter.formatBilingual(
      SolarHijriAdapter.fromGregorian(entry.scheduledFor),
      code,
    );
    final status = entry.dismissedAt != null
        ? l10n.notificationsStatusDismissed
        : entry.firedAt != null
        ? l10n.notificationsStatusDelivered
        : l10n.notificationsStatusScheduled;
    final (tint, ink) = _toneFor(entry.kind, c);
    final chip = _relativeChip(context, entry.scheduledFor, l10n);
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: tint,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Icon(Icons.notifications, color: ink, size: 20),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              _kindLabel(entry.kind, l10n),
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          EarthyChip(label: chip.label, tone: chip.tone, dense: true),
        ],
      ),
      subtitle: Text(
        '$scheduledLabel  ·  $status',
        style: TextStyle(fontSize: 11, color: c.inkMute),
      ),
    );
  }
}

(Color tint, Color ink) _toneFor(String kind, EarthyColors c) {
  switch (kind) {
    case 'sowOpensSoon':
    case 'sowOpensToday':
      return (c.fieldTint, c.fieldDeep);
    case 'sowClosesSoon':
      return (c.clayTint, c.clayDeep);
    case 'harvestStarts':
      return (c.wheatTint, const Color(0xFF6B4920));
    default:
      return (c.paperDeep, c.inkSoft);
  }
}

String _kindLabel(String kind, AppL10n l10n) {
  switch (kind) {
    case 'sowOpensSoon':
      return l10n.notificationsKindSowOpensSoon;
    case 'sowOpensToday':
      return l10n.notificationsKindSowOpensToday;
    case 'sowClosesSoon':
      return l10n.notificationsKindSowClosesSoon;
    case 'harvestStarts':
      return l10n.notificationsKindHarvestStarts;
    default:
      return kind;
  }
}

final _logProvider = FutureProvider<List<NotificationLogEntry>>(
  (ref) => ref.watch(notificationsRepositoryProvider).getAll(),
);
