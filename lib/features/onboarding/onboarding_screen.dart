// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/brand_logo.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_tag.dart';
import 'package:smart_farming_dss/app/widgets/field_horizon.dart';
import 'package:smart_farming_dss/app/widgets/paper_background.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/features/onboarding/onboarding_completed_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Phase 17B — Earthy 4-page onboarding carousel.
/// Page 1: value pitch.
/// Page 2: offline-first (added in Phase 17B per user decision).
/// Page 3: how to add a farm.
/// Page 4: language picker (taps update [localeProvider] immediately).
/// "Get started" / "Skip" both call [OnboardingCompletedNotifier.complete]
/// which flips the persisted flag and lets the router redirect to `/`.
const int _pageCount = 4;

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(onboardingCompletedProvider.notifier).complete();
    if (!mounted) return;
    GoRouter.of(context).go('/');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final isLast = _index == _pageCount - 1;
    return Scaffold(
      body: PaperBackground(
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Padding(
                  padding: const EdgeInsetsDirectional.all(8),
                  child: TextButton(
                    key: const Key('onboarding.skip'),
                    onPressed: _finish,
                    child: Text(l10n.onboardingSkip),
                  ),
                ),
              ),
              Expanded(
                child: PageView(
                  key: const Key('onboarding.pages'),
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _index = i),
                  children: [
                    _PitchPage(
                      step: 1,
                      title: l10n.onboardingPage1Title,
                      body: l10n.onboardingPage1Body,
                      illustration: const _ValueIllustration(),
                    ),
                    _PitchPage(
                      step: 2,
                      title: l10n.onboardingOfflineTitle,
                      body: l10n.onboardingOfflineBody,
                      tagVariant: TagVariant.clay,
                      illustration: const _OfflineIllustration(),
                    ),
                    _PitchPage(
                      step: 3,
                      title: l10n.onboardingPage2Title,
                      body: l10n.onboardingPage2Body,
                      tagVariant: TagVariant.wheat,
                      illustration: const _AddFarmIllustration(),
                    ),
                    _LanguagePickerPage(
                      step: 4,
                      title: l10n.onboardingPage3Title,
                      body: l10n.onboardingPage3Body,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pageCount, (i) {
                    final active = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsetsDirectional.symmetric(
                        horizontal: 4,
                      ),
                      width: active ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    key: const Key('onboarding.cta'),
                    onPressed: () {
                      if (isLast) {
                        _finish();
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                        );
                      }
                    },
                    child: Text(
                      isLast ? l10n.onboardingGetStarted : l10n.onboardingNext,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PitchPage extends StatelessWidget {
  const _PitchPage({
    required this.step,
    required this.title,
    required this.body,
    required this.illustration,
    this.tagVariant = TagVariant.field,
  });

  final int step;
  final String title;
  final String body;
  final Widget illustration;
  final TagVariant tagVariant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stepLabel =
        '${step.toString().padLeft(2, '0')} / '
        '${_pageCount.toString().padLeft(2, '0')}';
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          Center(child: illustration),
          const SizedBox(height: 24),
          EarthyCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EarthyTag(stepLabel, variant: tagVariant),
                const SizedBox(height: 12),
                Text(title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: context.earthy.inkSoft,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ValueIllustration extends StatelessWidget {
  const _ValueIllustration();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 80),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: const FieldHorizon(height: 160),
            ),
          ),
          const Positioned(
            top: 0,
            child: BrandLogo(size: BrandLogoSize.splash),
          ),
        ],
      ),
    );
  }
}

class _OfflineIllustration extends StatelessWidget {
  const _OfflineIllustration();
  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Container(
      width: 220,
      height: 240,
      decoration: BoxDecoration(
        color: c.paperDeep,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: c.paperLine),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.cloud_off_rounded, size: 88, color: c.clay),
          const PositionedDirectional(
            top: 16,
            end: 16,
            child: EarthyTag('OFFLINE', variant: TagVariant.wheat),
          ),
        ],
      ),
    );
  }
}

class _AddFarmIllustration extends StatelessWidget {
  const _AddFarmIllustration();
  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.agriculture, size: 140, color: c.field),
          PositionedDirectional(
            top: 0,
            end: 12,
            child: CircleAvatar(
              radius: 22,
              backgroundColor: c.wheat,
              child: const Icon(Icons.add, color: Colors.white, size: 26),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguagePickerPage extends ConsumerWidget {
  const _LanguagePickerPage({
    required this.step,
    required this.title,
    required this.body,
  });
  final int step;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final c = context.earthy;
    final current = ref.watch(localeProvider);
    final stepLabel =
        '${step.toString().padLeft(2, '0')} / '
        '${_pageCount.toString().padLeft(2, '0')}';
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          const BrandLogo(),
          const SizedBox(height: 12),
          EarthyTag(stepLabel, variant: TagVariant.sky),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: c.inkSoft),
          ),
          const SizedBox(height: 20),
          for (final entry in const [
            (Locale('fa', 'AF'), 'دری', 'Dari'),
            (Locale('ps', 'AF'), 'پښتو', 'Pashto'),
            (Locale('en'), 'English', 'English'),
          ])
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
              child: _LanguageCard(
                locale: entry.$1,
                primary: entry.$2,
                secondary: entry.$3,
                active: current == entry.$1,
                onTap: () => ref.read(localeProvider.notifier).set(entry.$1),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.locale,
    required this.primary,
    required this.secondary,
    required this.active,
    required this.onTap,
  });
  final Locale locale;
  final String primary;
  final String secondary;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: Key('onboarding.lang.${locale.languageCode}'),
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 14),
          decoration: BoxDecoration(
            color: active ? c.fieldTint : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: active ? c.field : c.paperLine,
              width: active ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? Colors.white : c.paperDeep,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  locale.languageCode == 'en' ? 'A' : 'ا',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: c.fieldDeep,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      primary,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      secondary,
                      style: TextStyle(fontSize: 12, color: c.inkMute),
                    ),
                  ],
                ),
              ),
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active ? c.field : Colors.transparent,
                  border: Border.all(
                    color: active ? c.field : c.paperLine,
                    width: 2,
                  ),
                ),
                child: active
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
