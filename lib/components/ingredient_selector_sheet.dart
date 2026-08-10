import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/components/add_ingredient_dialog.dart';
import 'package:cocktails/globals/cocktail_provider.dart';
import 'package:cocktails/cocktail_data.dart';
import 'package:cocktails/ingredient_category.dart';

@NowaGenerated()
class IngredientSelectorSheet extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const IngredientSelectorSheet({super.key});

  @override
  State<IngredientSelectorSheet> createState() {
    return _IngredientSelectorSheetState();
  }
}

@NowaGenerated()
class _IngredientSelectorSheetState extends State<IngredientSelectorSheet> {
  String _filterQuery = '';

  void _openAddIngredientDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddIngredientDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = CocktailProvider.of(context, listen: true);
    final readyCount = provider.readyToMakeCount;
    final totalSelected = provider.selectedIngredients.length;
    final List<String> categoryNames = [
      ...CocktailData.ingredientCategories.map((c) => c.categoryName),
    ];
    if (provider.customIngredients.any(
      (ing) => provider.getIngredientCategory(ing) == 'Custom Ingredients',
    )) {
      if (!categoryNames.contains('Custom Ingredients')) {
        categoryNames.add('Custom Ingredients');
      }
    }
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.tr('myBarHeader'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    provider.tr('selectedInStock', {
                      'count': '${totalSelected}',
                    }),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: const Icon(Icons.add_circle_outline, size: 18),
                      label: Text(provider.tr('addCustomIngredient')),
                      onPressed: () => _openAddIngredientDialog(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              onChanged: (val) {
                setState(() {
                  _filterQuery = val.toLowerCase().trim();
                });
              },
              decoration: InputDecoration(
                hintText: provider.tr('searchIngredientsPlaceholder'),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.5,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: categoryNames.length,
              itemBuilder: (context, index) {
                final categoryName = categoryNames[index];
                final standardCategoryObj = CocktailData.ingredientCategories
                    .firstWhere(
                      (c) => c.categoryName == categoryName,
                      orElse: () => const IngredientCategory(
                        categoryName: 'Custom Ingredients',
                        ingredients: const [],
                      ),
                    );
                final customInThisCategory = provider.customIngredients
                    .where(
                      (ing) =>
                          provider.getIngredientCategory(ing) == categoryName,
                    )
                    .toList();
                final Set<String> combinedList = Set.from(
                  standardCategoryObj.ingredients,
                );
                combinedList.addAll(customInThisCategory);
                final filteredList = combinedList.where((ing) {
                  if (_filterQuery.isEmpty) {
                    return true;
                  }
                  final translatedName = provider.tr(ing).toLowerCase();
                  final rawName = ing.toLowerCase();
                  return rawName.contains(_filterQuery) ||
                      translatedName.contains(_filterQuery);
                }).toList();
                if (filteredList.isEmpty) {
                  return const SizedBox.shrink();
                }
                final allCategorySelected = filteredList.every(
                  (ing) => provider.selectedIngredients.contains(ing),
                );
                final inStockInCat = filteredList
                    .where((ing) => provider.selectedIngredients.contains(ing))
                    .length;
                final translatedCategoryName = provider.tr(categoryName);
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.4,
                      ),
                    ),
                  ),
                  child: Theme(
                    data: theme.copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      title: Text(
                        translatedCategoryName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        provider.tr('inStockCountText', {
                          'count': '${inStockInCat}',
                          'total': '${filteredList.length}',
                        }),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              allCategorySelected
                                  ? Icons.deselect
                                  : Icons.select_all,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                            tooltip: allCategorySelected
                                ? 'Deselect All'
                                : 'Select All',
                            onPressed: () {
                              if (allCategorySelected) {
                                provider.removeAllIngredients(filteredList);
                              } else {
                                provider.addAllIngredients(filteredList);
                              }
                            },
                          ),
                          const Icon(Icons.expand_more),
                        ],
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 12,
                            right: 12,
                            bottom: 16,
                          ),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: filteredList.map((ingredient) {
                              final isSelected = provider.selectedIngredients
                                  .contains(ingredient);
                              final translatedIngredient = provider.tr(
                                ingredient,
                              );
                              return FilterChip(
                                selected: isSelected,
                                label: Text(translatedIngredient),
                                labelStyle: TextStyle(
                                  color: isSelected
                                      ? theme.colorScheme.onPrimary
                                      : theme.colorScheme.onSurface,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                                selectedColor: theme.colorScheme.primary,
                                checkmarkColor: theme.colorScheme.onPrimary,
                                backgroundColor: theme.colorScheme.surface,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(
                                    color: isSelected
                                        ? theme.colorScheme.primary
                                        : theme.colorScheme.outlineVariant,
                                  ),
                                ),
                                onSelected: (_) {
                                  provider.toggleIngredient(ingredient);
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                  ),
                  icon: const Icon(Icons.local_bar),
                  label: Text(
                    readyCount > 0
                        ? provider.tr('seeReadyCocktails', {
                            'count': '${readyCount}',
                          })
                        : provider.tr('viewCocktails', {
                            'count': '${totalSelected}',
                          }),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
