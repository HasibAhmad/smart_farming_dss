import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/earthy_card.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Five-principle explainer (CLAUDE.md §3.6 / §4.4.4). The principles are
/// the same five rules that the rotation engine uses; this screen is the
/// human-readable companion. Phase 18: each principle gets a tone-rotated
/// numbered badge so the page is visually scannable.
class RotationPrinciplesScreen extends StatelessWidget {
  const RotationPrinciplesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c = context.earthy;
    final principles = [
      l10n.rotPrinciple1,
      l10n.rotPrinciple2,
      l10n.rotPrinciple3,
      l10n.rotPrinciple4,
      l10n.rotPrinciple5,
    ];
    final tones = <(Color bg, Color fg)>[
      (c.fieldTint, c.fieldDeep),
      (c.clayTint, c.clayDeep),
      (c.wheatTint, const Color(0xFF6B4920)),
      (c.skyTint, const Color(0xFF2C4A66)),
      (c.soilTint, c.soil),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.knowledgeRotationPrinciples)),
      body: ListView.builder(
        key: const Key('rot.list'),
        padding: const EdgeInsetsDirectional.all(16),
        itemCount: principles.length,
        itemBuilder: (context, i) {
          final (bg, fg) = tones[i % tones.length];
          return Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 10),
            child: EarthyCard(
              padding: const EdgeInsetsDirectional.all(14),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${i + 1}',
                      style: TextStyle(
                        color: fg,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      principles[i],
                      style: const TextStyle(fontSize: 13.5, height: 1.45),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
