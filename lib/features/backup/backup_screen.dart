// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/core/backup/backup_codec.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class BackupScreen extends ConsumerWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsBackup)),
      body: ListView(
        key: const Key('backup.list'),
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          EarthyCard(
            padding: const EdgeInsetsDirectional.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.backupBlurb,
                  style: TextStyle(fontSize: 13, color: c.inkSoft, height: 1.4),
                ),
                const SizedBox(height: 14),
                Divider(height: 1, color: c.paperLine),
                const SizedBox(height: 14),
                FilledButton.icon(
                  key: const Key('backup.export'),
                  icon: const Icon(Icons.upload),
                  label: Text(l10n.backupExport),
                  onPressed: () => _export(context, ref),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const Key('backup.restore'),
                  icon: const Icon(Icons.download),
                  label: Text(l10n.backupRestore),
                  onPressed: () => _restore(context, ref),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final farms = await ref.read(farmRepositoryProvider).getAll();
    final diaryRepo = ref.read(diaryRepositoryProvider);
    final diary = <dynamic>[];
    for (final f in farms) {
      diary.addAll(await diaryRepo.forFarm(f.id));
    }
    final recs = await ref.read(recommendationsRepositoryProvider).getAll();
    final activeId = await ref
        .read(appSettingsRepositoryProvider)
        .getInt('active_farm_id');
    final backup = AppBackup(
      schemaVersion: kBackupSchemaVersion,
      exportedAt: DateTime.now(),
      farms: farms,
      diary: diary.cast(),
      recommendations: recs,
      settings: {'active_farm_id': activeId?.toString()},
    );
    final json = const BackupCodec().encode(backup);
    if (!context.mounted) return;
    await Share.share(json, subject: 'smart_farming_dss_backup.json');
  }

  Future<void> _restore(BuildContext context, WidgetRef ref) async {
    final l10n = AppL10n.of(context);
    final json = await showDialog<String>(
      context: context,
      builder: (_) => const _PasteJsonDialog(),
    );
    if (json == null || json.isEmpty) return;
    try {
      final backup = const BackupCodec().decode(json);
      // Naive merge: insert each entity, ignoring id collisions by clearing
      // the id (auto-increment will assign a fresh one).
      final farmRepo = ref.read(farmRepositoryProvider);
      final diaryRepo = ref.read(diaryRepositoryProvider);
      final recRepo = ref.read(recommendationsRepositoryProvider);
      for (final f in backup.farms) {
        await farmRepo.create(f.copyWith(id: 0));
      }
      for (final d in backup.diary) {
        await diaryRepo.create(d.copyWith(id: 0));
      }
      for (final r in backup.recommendations) {
        await recRepo.save(r, language: 'en');
      }
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.backupRestored)));
    } on Object catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.backupRestoreFailed}: $e')),
      );
    }
  }
}

class _PasteJsonDialog extends StatefulWidget {
  const _PasteJsonDialog();

  @override
  State<_PasteJsonDialog> createState() => _PasteJsonDialogState();
}

class _PasteJsonDialogState extends State<_PasteJsonDialog> {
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
      title: Text(l10n.backupPasteTitle),
      content: SizedBox(
        width: 400,
        height: 240,
        child: TextField(
          key: const Key('backup.paste.input'),
          controller: _ctrl,
          maxLines: null,
          expands: true,
          textAlignVertical: TextAlignVertical.top,
          decoration: InputDecoration(
            hintText: l10n.backupPasteHint,
            border: const OutlineInputBorder(),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          key: const Key('backup.paste.ok'),
          onPressed: () => Navigator.pop(context, _ctrl.text),
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }
}
