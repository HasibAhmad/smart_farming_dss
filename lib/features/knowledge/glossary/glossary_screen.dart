import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Glossary of agricultural terms in three languages, alphabetical
/// (CLAUDE.md §4.4.5). Source-of-truth term keys are listed here; per-locale
/// strings come from ARB.
class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({super.key});

  @override
  State<GlossaryScreen> createState() => _GlossaryScreenState();
}

class _GlossaryScreenState extends State<GlossaryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final entries = <_Entry>[
      _Entry(term: l10n.glossaryJeribTerm, def: l10n.glossaryJeribDef),
      _Entry(term: l10n.glossaryHectareTerm, def: l10n.glossaryHectareDef),
      _Entry(term: l10n.glossaryUreaTerm, def: l10n.glossaryUreaDef),
      _Entry(term: l10n.glossaryDapTerm, def: l10n.glossaryDapDef),
      _Entry(term: l10n.glossaryNpkTerm, def: l10n.glossaryNpkDef),
      _Entry(term: l10n.glossaryOrganicTerm, def: l10n.glossaryOrganicDef),
      _Entry(term: l10n.glossaryRotationTerm, def: l10n.glossaryRotationDef),
      _Entry(term: l10n.glossaryLegumeTerm, def: l10n.glossaryLegumeDef),
      _Entry(
        term: l10n.glossarySolarHijriTerm,
        def: l10n.glossarySolarHijriDef,
      ),
      _Entry(
        term: l10n.glossaryClimateZoneTerm,
        def: l10n.glossaryClimateZoneDef,
      ),
      _Entry(term: l10n.glossarySandyTerm, def: l10n.glossarySandyDef),
      _Entry(term: l10n.glossaryLoamyTerm, def: l10n.glossaryLoamyDef),
      _Entry(term: l10n.glossaryClayTerm, def: l10n.glossaryClayDef),
      _Entry(term: l10n.glossarySiltyTerm, def: l10n.glossarySiltyDef),
    ]..sort((a, b) => a.term.compareTo(b.term));

    final filtered = _query.isEmpty
        ? entries
        : entries
              .where(
                (e) =>
                    e.term.toLowerCase().contains(_query) ||
                    e.def.toLowerCase().contains(_query),
              )
              .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.knowledgeGlossary)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.all(16),
            child: TextField(
              key: const Key('glossary.search'),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.plannerCropSearchHint,
                border: const OutlineInputBorder(),
              ),
              onChanged: (s) => setState(() => _query = s.trim().toLowerCase()),
            ),
          ),
          Expanded(
            child: Builder(
              builder: (ctx) {
                final c = ctx.earthy;
                final tones = <(Color bg, Color fg)>[
                  (c.fieldTint, c.fieldDeep),
                  (c.clayTint, c.clayDeep),
                  (c.wheatTint, const Color(0xFF6B4920)),
                  (c.skyTint, const Color(0xFF2C4A66)),
                  (c.soilTint, c.soil),
                ];
                return ListView.builder(
                  key: const Key('glossary.list'),
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final (bg, fg) = tones[i % tones.length];
                    final initial = filtered[i].term.isEmpty
                        ? '?'
                        : filtered[i].term.characters.first;
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(bottom: 8),
                      child: EarthyCard(
                        padding: const EdgeInsetsDirectional.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                initial,
                                style: TextStyle(
                                  color: fg,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    filtered[i].term,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    filtered[i].def,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: c.inkSoft,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Entry {
  const _Entry({required this.term, required this.def});
  final String term;
  final String def;
}
