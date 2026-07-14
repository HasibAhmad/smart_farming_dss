import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/features/settings/pin_lock.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Full-screen PIN prompt the router redirects to whenever PIN is enabled
/// and the current session is locked. On successful unlock the screen
/// flips [pinUnlockedProvider] true and the router's refreshListenable
/// bounces back to `/`. CLAUDE.md §13 + Phase 18 v2 (issue 2).
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _ctrl = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _attempt() async {
    final stored = await ref
        .read(appSettingsRepositoryProvider)
        .get(pinValueKey);
    if (!mounted) return;
    if (_ctrl.text.trim() == stored) {
      ref.read(pinUnlockedProvider.notifier).unlock();
      // The router's refreshListenable picks up the unlock and bounces
      // us back to '/'; an explicit go is the belt-and-braces fallback
      // for tests that don't pump enough frames for the listenable to
      // fire.
      GoRouter.of(context).go('/');
    } else {
      setState(() => _error = AppL10n.of(context).pinIncorrect);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 96),
              const SizedBox(height: 16),
              Text(
                l10n.pinPromptTitle,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(l10n.pinPromptBody, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              TextField(
                key: const Key('pin.input'),
                controller: _ctrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                obscureText: true,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: l10n.pinLabel,
                  errorText: _error,
                  border: const OutlineInputBorder(),
                ),
                onSubmitted: (_) => _attempt(),
              ),
              const SizedBox(height: 16),
              FilledButton(
                key: const Key('pin.submit'),
                onPressed: _attempt,
                child: Text(l10n.pinUnlock),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
