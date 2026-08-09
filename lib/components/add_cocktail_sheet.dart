import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/components/add_ingredient_dialog.dart';
import 'package:cocktails/globals/cocktail_provider.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';
import 'package:cocktails/models/cocktail.dart';

@NowaGenerated()
class AddCocktailSheet extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const AddCocktailSheet({super.key});

  @override
  State<AddCocktailSheet> createState() {
    return _AddCocktailSheetState();
  }
}

@NowaGenerated()
class _AddCocktailSheetState extends State<AddCocktailSheet> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _instructionsController = TextEditingController();

  final TextEditingController _garnishController = TextEditingController();

  final TextEditingController _imageUrlController = TextEditingController();

  String _selectedCategory = 'Custom';

  String _selectedGlass = 'Highball Glass';

  final List<String> _categories = [
    'Custom',
    'Classics',
    'Tropical',
    'Martinis',
    'Refreshing',
    'Mocktails',
    'Savory',
  ];

  final List<String> _glasses = [
    'Highball Glass',
    'Coupe Glass',
    'Rocks Glass',
    'Martini Glass',
    'Hurricane Glass',
    'Wine Glass',
    'Copper Mug',
  ];

  final List<Map<String, String>> _ingredientsList = [
    {'name': 'White Rum', 'amount': '50 ml'},
    {'name': 'Lime Juice', 'amount': '25 ml'},
  ];

  final List<String> _presetImages = [
    'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
    'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
    'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
    'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _instructionsController.dispose();
    _garnishController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _addIngredientRow(List<String> availableIngs) {
    setState(() {
      final defaultIng = availableIngs.isNotEmpty
          ? availableIngs.first
          : 'Lime Juice';
      _ingredientsList.add({'name': defaultIng, 'amount': '30 ml'});
    });
  }

  void _removeIngredientRow(int index) {
    if (_ingredientsList.length > 1) {
      setState(() {
        _ingredientsList.removeAt(index);
      });
    }
  }

  void _openAddMasterIngredientDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddIngredientDialog(),
    );
  }

  void _saveCocktail() {
    if (_formKey.currentState!.validate()) {
      final provider = CocktailProvider.of(context, listen: false);
      final List<CocktailIngredient> ingredients = [];
      for (var item in _ingredientsList) {
        final name = item['name']?.trim() ?? '';
        final amount = item['amount']?.trim() ?? '1 dash';
        if (name.isNotEmpty) {
          ingredients.add(CocktailIngredient(name: name, amount: amount));
        }
      }
      if (ingredients.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select at least one ingredient!'),
          ),
        );
        return;
      }
      final String imgUrl = _imageUrlController.text.trim().isNotEmpty
          ? _imageUrlController.text.trim()
          : _presetImages[DateTime.now().millisecondsSinceEpoch %
                _presetImages.length];
      final newCocktail = Cocktail(
        id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text.trim(),
        imageUrl: imgUrl,
        category: _selectedCategory,
        glass: _selectedGlass,
        ingredients: ingredients,
        instructions: _instructionsController.text.trim().isNotEmpty
            ? _instructionsController.text.trim()
            : 'Mix ingredients with ice and serve cold.',
        garnish: _garnishController.text.trim().isNotEmpty
            ? _garnishController.text.trim()
            : 'Garnish as desired.',
        isPopular: false,
        tags: ['Custom', _selectedCategory],
      );
      provider.addCustomCocktail(newCocktail);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.tr('cocktailAddedSuccess')),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = CocktailProvider.of(context, listen: true);
    final availableIngs = provider.allAvailableIngredients;
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: _formKey,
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    provider.tr('addCocktail'),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Cocktail Name',
                      hintText: 'e.g. Turtle House Sunset, Passion Mojito...',
                      prefixIcon: const Icon(Icons.local_bar),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    validator: (val) {
                      if (val == null || val!.trim().isEmpty) {
                        return 'Please enter a cocktail name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: provider.tr('category'),
                            filled: true,
                            fillColor: theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.3),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedCategory,
                              isExpanded: true,
                              items: _categories
                                  .map(
                                    (cat) => DropdownMenuItem(
                                      value: cat,
                                      child: Text(provider.tr(cat)),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedCategory = val!);
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: provider.tr('glassType'),
                            filled: true,
                            fillColor: theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.3),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedGlass,
                              isExpanded: true,
                              items: _glasses
                                  .map(
                                    (glass) => DropdownMenuItem(
                                      value: glass,
                                      child: Text(
                                        glass,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedGlass = val!);
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        provider.tr('ingredientsAndAmounts'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.playlist_add, size: 22),
                            tooltip: provider.tr('addCustomIngredient'),
                            color: theme.colorScheme.primary,
                            onPressed: () =>
                                _openAddMasterIngredientDialog(context),
                          ),
                          TextButton.icon(
                            icon: const Icon(Icons.add, size: 18),
                            label: Text(provider.tr('addIngredientItem')),
                            onPressed: () => _addIngredientRow(availableIngs),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _ingredientsList.length,
                    itemBuilder: (context, index) {
                      final item = _ingredientsList[index];
                      String currentVal = item['name'] ?? '';
                      if (!availableIngs.contains(currentVal)) {
                        currentVal = availableIngs.isNotEmpty
                            ? availableIngs.first
                            : 'White Rum';
                        _ingredientsList[index]['name'] = currentVal;
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: InputDecorator(
                                decoration: InputDecoration(
                                  labelText: provider.tr('ingredientName'),
                                  filled: true,
                                  fillColor: theme
                                      .colorScheme
                                      .surfaceContainerHighest
                                      .withValues(alpha: 0.3),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: currentVal,
                                    isExpanded: true,
                                    items: availableIngs.map((ing) {
                                      final bool inStock = provider
                                          .selectedIngredients
                                          .contains(ing);
                                      final String display = provider.tr(ing);
                                      return DropdownMenuItem<String>(
                                        value: ing,
                                        child: Row(
                                          children: [
                                            Icon(
                                              inStock
                                                  ? Icons.check_circle
                                                  : Icons.circle_outlined,
                                              size: 14,
                                              color: inStock
                                                  ? Colors.green
                                                  : theme.colorScheme.outline,
                                            ),
                                            const SizedBox(width: 6),
                                            Expanded(
                                              child: Text(
                                                display,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontWeight: inStock
                                                      ? FontWeight.bold
                                                      : FontWeight.normal,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (newVal) {
                                      if (newVal != null) {
                                        setState(() {
                                          _ingredientsList[index]['name'] =
                                              newVal;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: TextFormField(
                                initialValue: item['amount'],
                                onChanged: (val) {
                                  _ingredientsList[index]['amount'] = val;
                                },
                                decoration: InputDecoration(
                                  hintText: provider.tr('amount'),
                                  filled: true,
                                  fillColor: theme
                                      .colorScheme
                                      .surfaceContainerHighest
                                      .withValues(alpha: 0.3),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: Colors.redAccent,
                              ),
                              onPressed: () => _removeIngredientRow(index),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _instructionsController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: provider.tr('instructions'),
                      hintText:
                          '1. Shake with ice.\n2. Strain into glass.\n3. Enjoy!',
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _garnishController,
                    decoration: InputDecoration(
                      labelText: provider.tr('garnishNotes'),
                      hintText: 'e.g. Fresh lime wheel and mint sprig.',
                      prefixIcon: const Icon(Icons.auto_awesome),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _imageUrlController,
                    decoration: InputDecoration(
                      labelText: provider.tr('imageUrlOptional'),
                      hintText: 'https://images.unsplash.com/...',
                      prefixIcon: const Icon(Icons.image),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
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
                    icon: const Icon(Icons.save),
                    label: Text(
                      provider.tr('saveCocktail'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: _saveCocktail,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
