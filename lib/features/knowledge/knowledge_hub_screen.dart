// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/app/widgets/earthy_chip.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Session-scoped query for the Knowledge hub search bar. Updated as the
/// user types; consumed by the inline results panel.
final knowledgeSearchQueryProvider = StateProvider<String>((_) => '');

/// Top-level Knowledge section. 5 tone-mapped tiles route to crop catalog,
/// fertilizer guide, soil guide, rotation principles, and glossary. Search
/// (Phase 18) filters the crop catalog in-place and routes the user to the
/// crop detail screen on tap.
class KnowledgeHubScreen extends ConsumerWidget {
  const KnowledgeHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final query = ref.watch(knowledgeSearchQueryProvider);
    final tiles = <_KnowledgeTile>[
      _KnowledgeTile(
        keyName: 'knowHub.crops',
        icon: Icons.eco_outlined,
        label: l10n.knowledgeCropCatalog,
        route: '/knowledge/crops',
        bg: c.fieldTint,
        fg: c.fieldDeep,
      ),
      _KnowledgeTile(
        keyName: 'knowHub.fertilizer',
        icon: Icons.science_outlined,
        label: l10n.knowledgeFertilizerGuide,
        route: '/knowledge/fertilizer',
        bg: c.skyTint,
        fg: const Color(0xFF2C4A66),
      ),
      _KnowledgeTile(
        keyName: 'knowHub.soil',
        icon: Icons.terrain,
        label: l10n.knowledgeSoilGuide,
        route: '/knowledge/soil',
        bg: c.soilTint,
        fg: c.soil,
      ),
      _KnowledgeTile(
        keyName: 'knowHub.rotation',
        icon: Icons.loop,
        label: l10n.knowledgeRotationPrinciples,
        route: '/knowledge/rotation',
        bg: c.clayTint,
        fg: c.clayDeep,
      ),
      _KnowledgeTile(
        keyName: 'knowHub.glossary',
        icon: Icons.menu_book,
        label: l10n.knowledgeGlossary,
        route: '/knowledge/glossary',
        bg: c.wheatTint,
        fg: const Color(0xFF6B4920),
      ),
    ];

    final showResults = query.trim().length >= 2;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.knowledge)),
      body: ListView(
        key: const Key('knowHub.grid'),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 16),
        children: [
          _SearchField(initialValue: query),
          const SizedBox(height: 12),
          if (showResults) ...[
            _CropSearchResults(query: query.trim()),
            const SizedBox(height: 12),
          ] else
            for (final t in tiles) ...[
              t.build(context),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

class _SearchField extends ConsumerStatefulWidget {
  const _SearchField({required this.initialValue});
  final String initialValue;
  @override
  ConsumerState<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<_SearchField> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: c.paperLine),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 0, 6, 0),
      child: Row(
        children: [
          Icon(Icons.search, size: 18, color: c.inkMute),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              key: const Key('knowledge.search.input'),
              controller: _ctrl,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: l10n.knowledgeSearchHint,
                border: InputBorder.none,
                isCollapsed: true,
                contentPadding: const EdgeInsetsDirectional.symmetric(
                  vertical: 12,
                ),
              ),
              onChanged: (s) =>
                  ref.read(knowledgeSearchQueryProvider.notifier).state = s,
            ),
          ),
          if (_ctrl.text.isNotEmpty)
            IconButton(
              key: const Key('knowledge.search.clear'),
              icon: const Icon(Icons.close, size: 18),
              onPressed: () {
                _ctrl.clear();
                ref.read(knowledgeSearchQueryProvider.notifier).state = '';
              },
            ),
        ],
      ),
    );
  }
}

/// Provider over the full crop list — small (~74 rows), cached at the
/// repository level, so in-memory `LIKE` filtering is cheap.
final _allCropsProvider = FutureProvider<List<Crop>>(
  (ref) => ref.watch(cropRepositoryProvider).getAll(),
);

class _CropSearchResults extends ConsumerWidget {
  const _CropSearchResults({required this.query});
  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final code = Localizations.localeOf(context).languageCode;
    final async = ref.watch(_allCropsProvider);
    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) =>
          Padding(padding: const EdgeInsets.all(16), child: Text('$e')),
      data: (crops) {
        final q = query.toLowerCase();
        final matches = crops
            .where((c) {
              bool contains(String? s) =>
                  s != null && s.toLowerCase().contains(q);
              return contains(c.canonicalDari) ||
                  contains(c.canonicalPashto) ||
                  contains(c.canonicalEnglish) ||
                  contains(c.scientificName);
            })
            .take(15)
            .toList();
        if (matches.isEmpty) {
          return Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: Text(l10n.knowledgeSearchEmpty),
          );
        }
        return Column(
          key: const Key('knowledge.search.results'),
          children: [
            for (final crop in matches)
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 8),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => GoRouter.of(
                      context,
                    ).push('/knowledge/crops/${crop.id}'),
                    child: EarthyCard(
                      padding: const EdgeInsetsDirectional.all(12),
                      child: Row(
                        children: [
                          CropEmblem(
                            canonicalEnglish: crop.canonicalEnglish,
                            size: 36,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _displayName(crop, code),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                if (crop.scientificName != null &&
                                    crop.scientificName!.isNotEmpty)
                                  Text(
                                    crop.scientificName!,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: c.inkMute,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          EarthyChip(
                            label: l10n.knowledgeSearchTypeCrop,
                            tone: ChipTone.field,
                            dense: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  String _displayName(Crop crop, String code) {
    switch (code) {
      case 'ps':
        return crop.canonicalPashto ?? crop.canonicalDari;
      case 'en':
        return crop.canonicalEnglish ?? crop.canonicalDari;
      default:
        return crop.canonicalDari;
    }
  }
}

class _KnowledgeTile {
  const _KnowledgeTile({
    required this.keyName,
    required this.icon,
    required this.label,
    required this.route,
    required this.bg,
    required this.fg,
  });
  final String keyName;
  final IconData icon;
  final String label;
  final String route;
  final Color bg;
  final Color fg;

  Widget build(BuildContext context) {
    final c = context.earthy;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: Key(keyName),
        borderRadius: BorderRadius.circular(20),
        onTap: () => GoRouter.of(context).push(route),
        child: EarthyCard(
          padding: const EdgeInsetsDirectional.all(14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: fg, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward, color: c.inkMute, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
