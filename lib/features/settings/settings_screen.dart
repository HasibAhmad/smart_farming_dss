// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/core/i18n/language_chip.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/features/settings/accessibility_providers.dart';
import 'package:smart_farming_dss/features/settings/pin_lock.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

const String notificationsEnabledKey = 'notifications_enabled';

final notificationsEnabledProvider = FutureProvider<bool>((ref) async {
  final raw = await ref
      .watch(appSettingsRepositoryProvider)
      .get(notificationsEnabledKey);
  // Default ON per CLAUDE.md §7.1.
  return raw == null || raw == 'true';
});

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final currentLocale = ref.watch(localeProvider);
    final notifAsync = ref.watch(notificationsEnabledProvider);
    final pinAsync = ref.watch(pinEnabledProvider);
    final themeMode = ref
        .watch(themeModeProvider)
        .maybeWhen(data: (m) => m, orElse: () => ThemeMode.system);
    final textScale = ref
        .watch(textScaleProvider)
        .maybeWhen(data: (s) => s, orElse: () => 1.0);
    final highContrast = ref
        .watch(highContrastProvider)
        .maybeWhen(data: (v) => v, orElse: () => false);

    final c = context.earthy;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        key: const Key('settings.list'),
        padding: const EdgeInsetsDirectional.only(bottom: 16),
        children: [
          _SettingsSection(
            label: l10n.settingsGroupPreferences,
            children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l10n.settingsLanguage),
                trailing: DropdownButton<Locale>(
                  key: const Key('settings.language'),
                  value: currentLocale,
                  items: [
                    _languageItem(const Locale('fa', 'AF'), 'دری'),
                    _languageItem(const Locale('ps', 'AF'), 'پښتو'),
                    _languageItem(const Locale('en'), 'English'),
                  ],
                  onChanged: (loc) {
                    if (loc != null) {
                      ref.read(localeProvider.notifier).set(loc);
                    }
                  },
                ),
              ),
              Divider(height: 1, color: c.paperLine),
              ListTile(
                leading: const Icon(Icons.brightness_6),
                title: Text(l10n.settingsTheme),
                trailing: DropdownButton<ThemeMode>(
                  key: const Key('settings.themeMode'),
                  value: themeMode,
                  items: [
                    DropdownMenuItem(
                      value: ThemeMode.system,
                      child: Text(l10n.settingsThemeSystem),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.light,
                      child: Text(l10n.settingsThemeLight),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.dark,
                      child: Text(l10n.settingsThemeDark),
                    ),
                  ],
                  onChanged: (m) {
                    if (m != null) {
                      ref.read(themeModeProvider.notifier).set(m);
                    }
                  },
                ),
              ),
              Divider(height: 1, color: c.paperLine),
              SwitchListTile(
                key: const Key('settings.highContrast'),
                secondary: const Icon(Icons.contrast),
                title: Text(l10n.settingsHighContrast),
                value: highContrast,
                onChanged: (v) =>
                    ref.read(highContrastProvider.notifier).set(value: v),
              ),
              Divider(height: 1, color: c.paperLine),
              ListTile(
                leading: const Icon(Icons.format_size),
                title: Text(l10n.settingsLargeText),
                trailing: DropdownButton<double>(
                  key: const Key('settings.textScale'),
                  value: textScale,
                  items: [
                    DropdownMenuItem(
                      value: 1,
                      child: Text(l10n.settingsTextScaleNormal),
                    ),
                    DropdownMenuItem(
                      value: 1.2,
                      child: Text(l10n.settingsTextScaleLarge),
                    ),
                    DropdownMenuItem(
                      value: 1.5,
                      child: Text(l10n.settingsTextScaleHuge),
                    ),
                  ],
                  onChanged: (s) {
                    if (s != null) ref.read(textScaleProvider.notifier).set(s);
                  },
                ),
              ),
            ],
          ),
          _SettingsSection(
            label: l10n.settingsGroupNotificationsSecurity,
            children: [
              SwitchListTile(
                key: const Key('settings.notifications'),
                secondary: const Icon(Icons.notifications),
                title: Text(l10n.settingsNotifications),
                value: notifAsync.maybeWhen(data: (v) => v, orElse: () => true),
                onChanged: (v) async {
                  await ref
                      .read(appSettingsRepositoryProvider)
                      .set(notificationsEnabledKey, v.toString());
                  ref.invalidate(notificationsEnabledProvider);
                },
              ),
              Divider(height: 1, color: c.paperLine),
              SwitchListTile(
                key: const Key('settings.pin'),
                secondary: const Icon(Icons.lock),
                title: Text(l10n.settingsPinLock),
                value: pinAsync.maybeWhen(data: (v) => v, orElse: () => false),
                onChanged: (v) => _togglePin(context, ref, v),
              ),
              if (pinAsync.maybeWhen(data: (v) => v, orElse: () => false)) ...[
                Divider(height: 1, color: c.paperLine),
                ListTile(
                  key: const Key('settings.pin.change'),
                  leading: const Icon(Icons.password),
                  title: Text(l10n.settingsPinChange),
                  onTap: () => _togglePin(context, ref, true),
                ),
              ],
              Divider(height: 1, color: c.paperLine),
              ListTile(
                key: const Key('settings.notificationsCenter'),
                leading: const Icon(Icons.history),
                title: Text(l10n.notificationsTitle),
                onTap: () => GoRouter.of(context).push('/notifications'),
              ),
            ],
          ),
          _SettingsSection(
            label: l10n.settingsGroupData,
            children: [
              ListTile(
                key: const Key('settings.backup'),
                leading: const Icon(Icons.backup),
                title: Text(l10n.settingsBackup),
                onTap: () => GoRouter.of(context).push('/backup'),
              ),
              Divider(height: 1, color: c.paperLine),
              ListTile(
                key: const Key('settings.exportEvalCsv'),
                leading: const Icon(Icons.assessment),
                title: Text(l10n.settingsExportEvalCsv),
                onTap: () => _exportEvalCsv(context, ref),
              ),
              Divider(height: 1, color: c.paperLine),
              ListTile(
                key: const Key('settings.clearEvalLog'),
                leading: const Icon(Icons.delete_sweep_outlined),
                title: Text(l10n.settingsClearEvalLog),
                onTap: () => _clearEvalLog(context, ref),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
            child: EarthyCard(
              padding: EdgeInsets.zero,
              child: Theme(
                data: Theme.of(context).copyWith(dividerColor: c.paperLine),
                child: ExpansionTile(
                  key: const Key('settings.about'),
                  leading: const Icon(Icons.info_outline),
                  title: Text(l10n.settingsAbout),
                  childrenPadding: const EdgeInsetsDirectional.fromSTEB(
                    16,
                    0,
                    16,
                    16,
                  ),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsAboutBody,
                      style: TextStyle(
                        fontSize: 13,
                        color: c.inkSoft,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _AboutRow(
                      icon: Icons.person_outline,
                      label: l10n.settingsAboutAuthor,
                      value: 'Hasib Ahmad Khaliqi',
                    ),
                    _AboutRow(
                      icon: Icons.school_outlined,
                      label: l10n.settingsAboutInstitution,
                      value: 'Kabul University · Faculty of Computer Science',
                    ),
                    _AboutRow(
                      icon: Icons.label_outline,
                      label: l10n.settingsAboutVersion,
                      value: l10n.settingsAppVersionCaption,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.settingsAboutMethodology,
                      style: TextStyle(
                        fontSize: 12,
                        color: c.inkMute,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  DropdownMenuItem<Locale> _languageItem(Locale locale, String label) {
    return DropdownMenuItem<Locale>(
      value: locale,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LanguageChip(locale: locale, size: 22),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }

  Future<void> _togglePin(
    BuildContext context,
    WidgetRef ref,
    bool enable,
  ) async {
    final l10n = AppL10n.of(context);
    final settings = ref.read(appSettingsRepositoryProvider);
    if (!enable) {
      await settings.set(pinEnabledKey, 'false');
      await settings.set(pinValueKey, null);
      ref.invalidate(pinEnabledProvider);
      return;
    }
    final pin = await showDialog<String>(
      context: context,
      builder: (_) => const _SetPinDialog(),
    );
    if (pin == null || pin.length < 4) return;
    await settings.set(pinValueKey, pin);
    await settings.set(pinEnabledKey, 'true');
    ref
      ..invalidate(pinEnabledProvider)
      ..invalidate(pinUnlockedProvider);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${l10n.pinSet} ${l10n.settingsPinSetHint}')),
    );
  }

  Future<void> _exportEvalCsv(BuildContext context, WidgetRef ref) async {
    final logger = EvaluationLogger(
      ref.read(evaluationEventsRepositoryProvider),
    );
    final events = await logger.getAll();
    final csv = const EvaluationCsvEncoder().encode(events);
    if (!context.mounted) return;
    await Share.share(csv, subject: 'evaluation_events.csv');
  }

  Future<void> _clearEvalLog(BuildContext context, WidgetRef ref) async {
    final l10n = AppL10n.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.settingsClearEvalLog),
        content: Text(l10n.settingsClearEvalLogConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(MaterialLocalizations.of(ctx).okButtonLabel),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    final logger = EvaluationLogger(
      ref.read(evaluationEventsRepositoryProvider),
    );
    await logger.clear();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.settingsClearEvalLogDone)));
  }
}

class _AboutRow extends StatelessWidget {
  const _AboutRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: c.inkMute),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: c.inkMute,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.label, required this.children});
  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 6),
            child: Text(
              label.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
                color: c.inkMute,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
            child: EarthyCard(
              padding: EdgeInsets.zero,
              child: Column(children: children),
            ),
          ),
        ],
      ),
    );
  }
}

class _SetPinDialog extends StatefulWidget {
  const _SetPinDialog();

  @override
  State<_SetPinDialog> createState() => _SetPinDialogState();
}

class _SetPinDialogState extends State<_SetPinDialog> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return AlertDialog(
      title: Text(l10n.pinSetTitle),
      content: TextField(
        key: const Key('pin.set.input'),
        controller: _ctrl,
        keyboardType: TextInputType.number,
        maxLength: 6,
        obscureText: true,
        decoration: InputDecoration(
          labelText: l10n.pinLabel,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          key: const Key('pin.set.ok'),
          onPressed: () => Navigator.pop(context, _ctrl.text.trim()),
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }
}
