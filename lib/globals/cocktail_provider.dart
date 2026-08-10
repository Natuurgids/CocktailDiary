import 'package:flutter/material.dart';
import 'package:cocktails/models/cocktail.dart';
import 'package:cocktails/globals/app_constants.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/cocktail_data.dart';
import 'package:cocktails/app_translations.dart';
import 'package:provider/provider.dart';

@NowaGenerated()
class CocktailProvider extends ChangeNotifier {
  final Set<String> _selectedIngredients = {
    'Lime Juice',
    'White Rum',
    'Simple Syrup',
    'Fresh Mint Leaves',
    'Club Soda',
    'Vodka',
    'Tequila',
    'Lemon Juice',
  };

  final Set<String> _favoriteIds = {'mojito', 'margarita'};

  final List<String> _customIngredients = [];

  final Map<String, String> _customIngredientCategories = {};

  final List<Cocktail> _customCocktails = [];

  String _searchQuery = '';

  String _selectedCategory = 'All';

  bool _pantryOnly = false;

  String _currentLanguage = 'en';

  String _barName = AppConstants.barName;

  String _barLocationHeader = AppConstants.barLocationHeader;

  String _barAddress = AppConstants.barAddress;

  String _barWebsiteUrl = AppConstants.barWebsiteUrl;

  String _barReviewUrl = AppConstants.barReviewUrl;

  String _barDirectionsUrl = AppConstants.barDirectionsUrl;

  String get barName {
    return _barName;
  }

  String get barLocationHeader {
    return _barLocationHeader;
  }

  String get barAddress {
    return _barAddress;
  }

  String get barWebsiteUrl {
    return _barWebsiteUrl;
  }

  String get barReviewUrl {
    return _barReviewUrl;
  }

  String get barDirectionsUrl {
    return _barDirectionsUrl;
  }

  Set<String> get selectedIngredients {
    return _selectedIngredients;
  }

  Set<String> get favoriteIds {
    return _favoriteIds;
  }

  List<String> get customIngredients {
    return _customIngredients;
  }

  Map<String, String> get customIngredientCategories {
    return _customIngredientCategories;
  }

  List<Cocktail> get customCocktails {
    return _customCocktails;
  }

  String get searchQuery {
    return _searchQuery;
  }

  String get selectedCategory {
    return _selectedCategory;
  }

  bool get pantryOnly {
    return _pantryOnly;
  }

  String get currentLanguage {
    return _currentLanguage;
  }

  List<Cocktail> get allCocktails {
    return [..._customCocktails, ...CocktailData.cocktails];
  }

  List<Cocktail> get filteredCocktails {
    final list = allCocktails.where((cocktail) {
      if (_selectedCategory == 'Favorites') {
        if (!_favoriteIds.contains(cocktail.id)) {
          return false;
        }
      } else if (_selectedCategory == 'Custom' ||
          _selectedCategory == 'My Cocktails') {
        if (!_customCocktails.any((c) => c.id == cocktail.id)) {
          return false;
        }
      } else if (_selectedCategory == 'Popular') {
        if (!cocktail.isPopular) {
          return false;
        }
      } else if (_selectedCategory != 'All' &&
          cocktail.category != _selectedCategory) {
        return false;
      }
      if (_pantryOnly) {
        if (!canMake(cocktail)) {
          return false;
        }
      }
      if (_searchQuery.trim().isNotEmpty) {
        final query = _searchQuery.toLowerCase().trim();
        final matchesName = cocktail.name.toLowerCase().contains(query);
        final matchesCategory = cocktail.category.toLowerCase().contains(query);
        final matchesIngredient = cocktail.ingredients.any((ing) {
          final translated = tr(ing.name).toLowerCase();
          return ing.name.toLowerCase().contains(query) ||
              translated.contains(query);
        });
        final matchesTags = cocktail.tags.any(
          (tag) => tag.toLowerCase().contains(query),
        );
        if (!matchesName &&
            !matchesCategory &&
            !matchesIngredient &&
            !matchesTags) {
          return false;
        }
      }
      return true;
    }).toList();
    if (_selectedCategory == 'All') {
      list.sort((a, b) {
        if (a.isPopular && !b.isPopular) {
          return -1;
        }
        if (!a.isPopular && b.isPopular) {
          return 1;
        }
        return 0;
      });
    }
    return list;
  }

  int get readyToMakeCount {
    return allCocktails.where((c) => canMake(c)).length;
  }

  List<String> get allAvailableIngredients {
    final Set<String> all = Set.from(CocktailData.getAllIngredientNames());
    all.addAll(_customIngredients);
    return all.toList()..sort();
  }

  void setLanguage(String langCode) {
    if (_currentLanguage != langCode) {
      _currentLanguage = langCode;
      notifyListeners();
    }
  }

  void updateBarConfig({
    required String barName,
    required String barLocationHeader,
    required String barAddress,
    required String barWebsiteUrl,
    required String barReviewUrl,
    required String barDirectionsUrl,
  }) {
    _barName = barName.trim();
    _barLocationHeader = barLocationHeader.trim();
    _barAddress = barAddress.trim();
    _barWebsiteUrl = barWebsiteUrl.trim();
    _barReviewUrl = barReviewUrl.trim();
    _barDirectionsUrl = barDirectionsUrl.trim();
    notifyListeners();
  }

  void resetBarConfig() {
    _barName = AppConstants.barName;
    _barLocationHeader = AppConstants.barLocationHeader;
    _barAddress = AppConstants.barAddress;
    _barWebsiteUrl = AppConstants.barWebsiteUrl;
    _barReviewUrl = AppConstants.barReviewUrl;
    _barDirectionsUrl = AppConstants.barDirectionsUrl;
    notifyListeners();
  }

  String tr(String key, [Map<String, String>? args]) {
    return AppTranslations.tr(_currentLanguage, key, args);
  }

  void addCustomIngredient(
    String ingredient, {
    String category = 'Custom Ingredients',
  }) {
    final trimmed = ingredient.trim();
    if (trimmed.isNotEmpty) {
      if (!_customIngredients.contains(trimmed)) {
        _customIngredients.add(trimmed);
      }
      _customIngredientCategories[trimmed] = category;
      _selectedIngredients.add(trimmed);
      notifyListeners();
    }
  }

  String getIngredientCategory(String ingredientName) {
    return _customIngredientCategories[ingredientName] ?? 'Custom Ingredients';
  }

  void addCustomCocktail(Cocktail cocktail) {
    _customCocktails.insert(0, cocktail);
    notifyListeners();
  }

  void toggleIngredient(String ingredient) {
    if (_selectedIngredients.contains(ingredient)) {
      _selectedIngredients.remove(ingredient);
    } else {
      _selectedIngredients.add(ingredient);
    }
    notifyListeners();
  }

  void addAllIngredients(List<String> ingredients) {
    _selectedIngredients.addAll(ingredients);
    notifyListeners();
  }

  void removeAllIngredients(List<String> ingredients) {
    _selectedIngredients.removeAll(ingredients);
    notifyListeners();
  }

  void clearAllIngredients() {
    _selectedIngredients.clear();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void togglePantryOnly() {
    _pantryOnly = !_pantryOnly;
    notifyListeners();
  }

  void toggleFavorite(String cocktailId) {
    if (_favoriteIds.contains(cocktailId)) {
      _favoriteIds.remove(cocktailId);
    } else {
      _favoriteIds.add(cocktailId);
    }
    notifyListeners();
  }

  bool isFavorite(String cocktailId) {
    return _favoriteIds.contains(cocktailId);
  }

  bool canMake(Cocktail cocktail) {
    if (cocktail.ingredients.isEmpty) {
      return false;
    }
    return cocktail.ingredients.every(
      (ing) => _selectedIngredients.any(
        (selected) => selected.toLowerCase() == ing.name.toLowerCase(),
      ),
    );
  }

  int getMatchingCount(Cocktail cocktail) {
    int count = 0;
    for (var ing in cocktail.ingredients) {
      if (_selectedIngredients.any(
        (s) => s.toLowerCase() == ing.name.toLowerCase(),
      )) {
        count++;
      }
    }
    return count;
  }

  List<String> getMissingIngredients(Cocktail cocktail) {
    final List<String> missing = [];
    for (var ing in cocktail.ingredients) {
      if (!_selectedIngredients.any(
        (s) => s.toLowerCase() == ing.name.toLowerCase(),
      )) {
        missing.add(ing.name);
      }
    }
    return missing;
  }

  static CocktailProvider of(BuildContext context, {bool listen = false}) {
    return Provider.of<CocktailProvider>(context, listen: listen);
  }
}
