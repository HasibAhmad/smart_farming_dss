import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Settings keys controlling the optional PIN lock (CLAUDE.md §13).
const String pinEnabledKey = 'pin_enabled';
const String pinValueKey = 'pin_value';

/// Whether a PIN is configured. The unlocked state is per-session and held
/// in [pinUnlockedProvider] — re-locks on every cold start.
final pinEnabledProvider = FutureProvider<bool>((ref) async {
  final raw = await ref.watch(appSettingsRepositoryProvider).get(pinEnabledKey);
  return raw == 'true';
});

class PinUnlockedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void unlock() => state = true;
  void lock() => state = false;
}

final pinUnlockedProvider = NotifierProvider<PinUnlockedNotifier, bool>(
  PinUnlockedNotifier.new,
);

/// Wraps any sensitive screen body. When PIN is enabled and the session
/// hasn't unlocked yet, shows a 4-digit prompt instead of [child].
///
/// We must not render [child] while the enabled-flag is still loading from
/// the user-state DB: otherwise the gated screen body would briefly mount
/// and run its own queries before the prompt swaps in.
///
/// As of Phase 18 v2 the whole app is gated at the router level (see
/// [LockScreen] and the `/lock` route); this widget is retained for
/// surfaces that may want extra protection in the future.
@Deprecated(
  'App-wide PIN gating happens in lib/app/router.dart; use LockScreen instead.',
)
class PinGate extends ConsumerWidget {
  const PinGate({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(pinEnabledProvider)
        .when(
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
          data: (enabled) {
            final unlocked = ref.watch(pinUnlockedProvider);
            if (!enabled || unlocked) return child;
            return _PinPrompt(
              onUnlocked: () => ref.read(pinUnlockedProvider.notifier).unlock(),
            );
          },
        );
  }
}

class _PinPrompt extends ConsumerStatefulWidget {
  const _PinPrompt({required this.onUnlocked});
  final VoidCallback onUnlocked;
  @override
  ConsumerState<_PinPrompt> createState() => _PinPromptState();
}

class _PinPromptState extends ConsumerState<_PinPrompt> {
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
      widget.onUnlocked();
    } else {
      setState(() => _error = AppL10n.of(context).pinIncorrect);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.pinPromptTitle)),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(24),
        child: Column(
          children: [
            const SizedBox(height: 24),
            const Icon(Icons.lock, size: 72),
            const SizedBox(height: 16),
            Text(l10n.pinPromptBody, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            TextField(
              key: const Key('pin.input'),
              controller: _ctrl,
              keyboardType: TextInputType.number,
              maxLength: 6,
              obscureText: true,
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
    );
  }
}
