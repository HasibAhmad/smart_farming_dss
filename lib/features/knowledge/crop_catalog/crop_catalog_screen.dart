// Long lines stem from chained l10n calls inside string interpolations.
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

/// Searchable + filterable crop list (CLAUDE.md §4.4.1).
///
/// Filters: free-text query (matches any of the three localized names or
/// scientific name) + crop category (cereal/vegetable/fruit/legume/oilseed/
/// industrial/spice).
class CropCatalogScreen extends ConsumerStatefulWidget {
  const CropCatalogScreen({super.key});

  @override
  ConsumerState<CropCatalogScreen> createState() => _CropCatalogScreenState();
}

class _CropCatalogScreenState extends ConsumerState<CropCatalogScreen> {
  String _query = '';
  String? _category;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final cropsAsync = ref.watch(_allCropsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.knowledgeCropCatalog)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
            child: TextField(
              key: const Key('catalog.search'),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.plannerCropSearchHint,
                border: const OutlineInputBorder(),
              ),
              onChanged: (s) => setState(() => _query = s.trim().toLowerCase()),
            ),
          ),
          cropsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsetsDirectional.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsetsDirectional.all(16),
              child: Text('$e'),
            ),
            data: (crops) => _CategoryChips(
              selected: _category,
              categories: _categoriesFrom(crops),
              onSelected: (c) => setState(() => _category = c),
              l10n: l10n,
            ),
          ),
          Expanded(
            child: cropsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (crops) {
                final filtered = _filter(crops, code);
                if (filtered.isEmpty) {
                  return Center(child: Text(l10n.catalogEmpty));
                }
                return ListView.builder(
                  key: const Key('catalog.list'),
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final c = filtered[i];
                    return Padding(
                      key: Key('catalog.row.${c.id}'),
                      padding: const EdgeInsetsDirectional.only(bottom: 8),
                      child: _CatalogRow(crop: c, code: code, l10n: l10n),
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

  List<Crop> _filter(List<Crop> crops, String code) {
    return crops.where((c) {
      if (_category != null && c.cropCategory != _category) return false;
      if (_query.isEmpty) return true;
      final names = [
        c.canonicalDari,
        c.canonicalPashto ?? '',
        c.canonicalEnglish ?? '',
        c.scientificName ?? '',
      ];
      return names.any((n) => n.toLowerCase().contains(_query));
    }).toList();
  }

  List<String> _categoriesFrom(List<Crop> crops) {
    final cats =
        crops.map((c) => c.cropCategory).whereType<String>().toSet().toList()
          ..sort();
    return cats;
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({
    required this.selected,
    required this.categories,
    required this.onSelected,
    required this.l10n,
  });
  final String? selected;
  final List<String> categories;
  final ValueChanged<String?> onSelected;
  final AppL10n l10n;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView(
        key: const Key('catalog.categories'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(l10n.catalogCategoryAll),
              selected: selected == null,
              onSelected: (_) => onSelected(null),
            ),
          ),
          for (final c in categories)
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text(_categoryLabel(c, l10n)),
                selected: selected == c,
                onSelected: (_) => onSelected(c),
              ),
            ),
        ],
      ),
    );
  }
}

class _CatalogRow extends StatelessWidget {
  const _CatalogRow({
    required this.crop,
    required this.code,
    required this.l10n,
  });
  final Crop crop;
  final String code;
  final AppL10n l10n;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => GoRouter.of(context).push('/knowledge/crops/${crop.id}'),
        child: EarthyCard(
          padding: const EdgeInsetsDirectional.all(12),
          child: Row(
            children: [
              CropEmblem(canonicalEnglish: crop.canonicalEnglish, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _localizedName(crop, code),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (crop.scientificName != null)
                      Text(
                        crop.scientificName!,
                        style: TextStyle(
                          fontSize: 11,
                          color: c.inkMute,
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              if (crop.cropCategory != null)
                EarthyChip(
                  label: _categoryLabel(crop.cropCategory!, l10n),
                  tone: ChipTone.field,
                  dense: true,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

String _localizedName(Crop c, String code) {
  switch (code) {
    case 'ps':
      return c.canonicalPashto ?? c.canonicalDari;
    case 'en':
      return c.canonicalEnglish ?? c.canonicalDari;
    default:
      return c.canonicalDari;
  }
}

String _categoryLabel(String key, AppL10n l10n) {
  switch (key) {
    case 'cereal':
      return l10n.cropCategoryCereal;
    case 'vegetable':
      return l10n.cropCategoryVegetable;
    case 'fruit':
      return l10n.cropCategoryFruit;
    case 'legume':
      return l10n.cropCategoryLegume;
    case 'oilseed':
      return l10n.cropCategoryOilseed;
    case 'industrial':
      return l10n.cropCategoryIndustrial;
    case 'spice':
      return l10n.cropCategorySpice;
    default:
      return key;
  }
}

final _allCropsProvider = FutureProvider<List<Crop>>(
  (ref) => ref.watch(cropRepositoryProvider).getAll(),
);
