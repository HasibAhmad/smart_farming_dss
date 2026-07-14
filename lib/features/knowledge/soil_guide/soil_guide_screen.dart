// RadioListTile.groupValue/onChanged were deprecated in 3.32.0-0.0.pre in
// favour of a new RadioGroup ancestor. The migration target API isn't yet
// stable across the Flutter SDK version we lock to; suppress the deprecation
// lint until Phase 14 polish.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Soil guide (CLAUDE.md §4.4.3): the 4 simple soil classes plus a 3-question
/// identification quiz that maps free-text answers to a predicted class.
class SoilGuideScreen extends ConsumerWidget {
  const SoilGuideScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final soilsAsync = ref.watch(_soilTypesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.knowledgeSoilGuide)),
      body: soilsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (soils) => ListView(
          key: const Key('soil.list'),
          padding: const EdgeInsetsDirectional.all(16),
          children: [
            for (final s in soils) _SoilCard(soil: s),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('soil.openQuiz'),
              icon: const Icon(Icons.quiz),
              label: Text(l10n.soilQuizCta),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SoilQuizScreen(soils: soils),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoilCard extends StatelessWidget {
  const _SoilCard({required this.soil});
  final SoilType soil;

  static const _iconBg = <String, Color>{
    'sandy': Color(0xFFEED9B0),
    'loamy': Color(0xFFD7BE9C),
    'clay': Color(0xFFC79877),
    'silty': Color(0xFFBFCBD4),
  };
  static const _iconFg = <String, Color>{
    'sandy': Color(0xFF8B6A2E),
    'loamy': Color(0xFF6B4920),
    'clay': Color(0xFF5A3416),
    'silty': Color(0xFF40576B),
  };
  static const _iconData = <String, IconData>{
    'sandy': Icons.grain,
    'loamy': Icons.spa_outlined,
    'clay': Icons.layers_outlined,
    'silty': Icons.water_drop_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final code = Localizations.localeOf(context).languageCode;
    final classKey = (soil.nameEnglish ?? '').toLowerCase();
    String name() {
      switch (code) {
        case 'ps':
          return soil.namePashto ?? soil.nameDari;
        case 'en':
          return soil.nameEnglish ?? soil.nameDari;
        default:
          return soil.nameDari;
      }
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: EarthyCard(
        key: Key('soil.card.${soil.id}'),
        padding: const EdgeInsetsDirectional.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _iconBg[classKey] ?? c.soilTint,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Icon(
                _iconData[classKey] ?? Icons.terrain,
                color: _iconFg[classKey] ?? c.soil,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (soil.description != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      soil.description!,
                      style: const TextStyle(fontSize: 13, height: 1.4),
                    ),
                  ],
                  if (soil.identificationHint != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      soil.identificationHint!,
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.4,
                        color: c.inkMute,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Quiz
// ---------------------------------------------------------------------------

/// 3-question quiz mapping (1) drainage, (2) feel-when-wet, (3) crumbliness
/// to one of Sandy / Loamy / Clay / Silty. Each answer contributes 1 point
/// to its associated class; ties resolve to Loamy (the most common).
class SoilQuizScreen extends StatefulWidget {
  const SoilQuizScreen({required this.soils, super.key});
  final List<SoilType> soils;

  @override
  State<SoilQuizScreen> createState() => _SoilQuizScreenState();
}

class _SoilQuizScreenState extends State<SoilQuizScreen> {
  final _scores = <String, int>{'sandy': 0, 'loamy': 0, 'clay': 0, 'silty': 0};

  void _vote(String classKey) {
    setState(() {
      _scores[classKey] = (_scores[classKey] ?? 0) + 1;
    });
  }

  String _winner() {
    final entries = _scores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (entries.first.value == 0 ||
        (entries.length > 1 && entries[0].value == entries[1].value)) {
      return 'loamy';
    }
    return entries.first.key;
  }

  String _localizedClassName(String key) {
    final code = Localizations.localeOf(context).languageCode;
    final match = widget.soils.firstWhere(
      (s) => (s.nameEnglish ?? '').toLowerCase() == key,
      orElse: () => widget.soils.first,
    );
    switch (code) {
      case 'ps':
        return match.namePashto ?? match.nameDari;
      case 'en':
        return match.nameEnglish ?? match.nameDari;
      default:
        return match.nameDari;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final answered = _scores.values.reduce((a, b) => a + b);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.soilQuizTitle)),
      body: ListView(
        key: const Key('soil.quiz.list'),
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          _Question(
            question: l10n.soilQuizQ1,
            options: [
              _Opt(label: l10n.soilQuizQ1A1, classKey: 'sandy'),
              _Opt(label: l10n.soilQuizQ1A2, classKey: 'loamy'),
              _Opt(label: l10n.soilQuizQ1A3, classKey: 'clay'),
            ],
            onSelected: _vote,
          ),
          _Question(
            question: l10n.soilQuizQ2,
            options: [
              _Opt(label: l10n.soilQuizQ2A1, classKey: 'sandy'),
              _Opt(label: l10n.soilQuizQ2A2, classKey: 'silty'),
              _Opt(label: l10n.soilQuizQ2A3, classKey: 'clay'),
            ],
            onSelected: _vote,
          ),
          _Question(
            question: l10n.soilQuizQ3,
            options: [
              _Opt(label: l10n.soilQuizQ3A1, classKey: 'loamy'),
              _Opt(label: l10n.soilQuizQ3A2, classKey: 'silty'),
              _Opt(label: l10n.soilQuizQ3A3, classKey: 'clay'),
            ],
            onSelected: _vote,
          ),
          const SizedBox(height: 16),
          if (answered >= 3)
            EarthyCard(
              key: const Key('soil.quiz.result'),
              padding: const EdgeInsetsDirectional.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.soilQuizResultTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(_localizedClassName(_winner())),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Opt {
  const _Opt({required this.label, required this.classKey});
  final String label;
  final String classKey;
}

class _Question extends StatefulWidget {
  const _Question({
    required this.question,
    required this.options,
    required this.onSelected,
  });
  final String question;
  final List<_Opt> options;
  final ValueChanged<String> onSelected;

  @override
  State<_Question> createState() => _QuestionState();
}

class _QuestionState extends State<_Question> {
  int? _picked;

  @override
  Widget build(BuildContext context) {
    return EarthyCard(
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.question, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          for (var i = 0; i < widget.options.length; i++)
            RadioListTile<int>(
              value: i,
              groupValue: _picked,
              title: Text(widget.options[i].label),
              onChanged: _picked != null
                  ? null
                  : (v) {
                      setState(() => _picked = v);
                      widget.onSelected(widget.options[i].classKey);
                    },
            ),
        ],
      ),
    );
  }
}

final _soilTypesProvider = FutureProvider<List<SoilType>>(
  (ref) => ref.watch(soilRepositoryProvider).getAllSimpleTypes(),
);
