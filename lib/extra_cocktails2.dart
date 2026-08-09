import 'package:cocktails/models/cocktail.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';

@NowaGenerated()
class ExtraCocktails2 {
  static final List<Cocktail> list = _generateRecipes();

  static List<Cocktail> _generateRecipes() {
    final List<Cocktail> recipes = [];
    final List<String> baseSpirits = [
      'Bourbon',
      'Tequila',
      'Vodka',
      'Gin',
      'Dark Rum',
      'White Rum',
      'Spiced Rum',
      'Mezcal',
      'Cognac / Brandy',
      'Cachaça',
    ];
    final List<String> categories = [
      'Popular',
      'Classics',
      'Tropical',
      'Martinis',
      'Refreshing',
      'Savory',
    ];
    final List<String> glasses = [
      'Highball Glass',
      'Rocks Glass',
      'Coupe Glass',
      'Hurricane Glass',
      'Martini Glass',
      'Collins Glass',
      'Copper Mug',
      'Wine Glass',
    ];
    final List<Map<String, String>> descriptors = [
      {'prefix': 'Island', 'tag': 'Tropical'},
      {'prefix': 'Spiced', 'tag': 'Warm'},
      {'prefix': 'Crystal', 'tag': 'Clean'},
      {'prefix': 'Smoky', 'tag': 'Complex'},
      {'prefix': 'Citrus', 'tag': 'Tart'},
      {'prefix': 'Honey', 'tag': 'Sweet'},
      {'prefix': 'Botanical', 'tag': 'Herbal'},
      {'prefix': 'Crimson', 'tag': 'Fruity'},
      {'prefix': 'Sparkling', 'tag': 'Bubbly'},
      {'prefix': 'Pacific', 'tag': 'Exotic'},
    ];
    final List<String> secondaryIngredients = [
      'Triple Sec / Cointreau',
      'Aperol',
      'Campari',
      'St-Germain / Elderflower Liqueur',
      'Sweet Vermouth',
      'Dry Vermouth',
      'Maraschino Liqueur',
      'Absinthe',
      'Blue Curaçao',
      'Peach Schnapps',
      'Jägermeister',
      'Apple Schnapps',
    ];
    final List<String> juices = [
      'Lemon Juice',
      'Lime Juice',
      'Grapefruit Juice',
      'Pineapple Juice',
      'Cranberry Juice',
      'Orange Juice',
    ];
    final List<String> mixers = [
      'Ginger Beer',
      'Club Soda',
      'Tonic Water',
      'Ginger Ale',
      'Cola',
    ];
    final List<String> syrups = [
      'Honey Syrup',
      'Simple Syrup',
      'Agave Nectar',
      'Grenadine',
      'Orgeat (Almond Syrup)',
      'Honey-Ginger Syrup',
    ];
    int idCount = 1;
    for (int i = 0; i < 10; i++) {
      if (recipes.length >= 100) {
        break;
      }
      for (int j = 0; j < 10; j++) {
        if (recipes.length >= 100) {
          break;
        }
        final spirit = baseSpirits[i % baseSpirits.length];
        final desc = descriptors[j % descriptors.length];
        final category = categories[(i * 3 + j) % categories.length];
        final glass = glasses[(i + j * 2) % glasses.length];
        final secondary =
            secondaryIngredients[(i * 2 + j) % secondaryIngredients.length];
        final juice = juices[(i + j * 4) % juices.length];
        final mixer = mixers[(i * 3 + j) % mixers.length];
        final syrup = syrups[(i + j) % syrups.length];
        final name =
            '${desc['prefix']} ${spirit} ${j % 2 == 0 ? 'Punch' : 'Delight'}';
        final id =
            'ec2-${idCount++}-${spirit.toLowerCase().replaceAll(' ', '-').replaceAll('/', '')}';
        final String tagVal = desc['tag'] ?? 'Featured';
        recipes.add(
          Cocktail(
            id: id,
            name: name,
            imageUrl:
                'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
            category: category,
            glass: glass,
            ingredients: [
              CocktailIngredient(name: spirit, amount: '50 ml'),
              CocktailIngredient(name: secondary, amount: '20 ml'),
              CocktailIngredient(name: juice, amount: '30 ml'),
              CocktailIngredient(name: syrup, amount: '15 ml'),
              CocktailIngredient(name: mixer, amount: 'Top up'),
            ],
            instructions:
                '1. Combine ${spirit}, ${secondary}, ${juice}, and ${syrup} in a shaker packed with ice.\n2. Shake vigorously for 15 seconds.\n3. Pour into a ${glass} filled with fresh ice and top with ${mixer}.',
            garnish:
                'Garnish with a fresh citrus wedge, mint sprig, or cherry.',
            isPopular: (i + j * 2) % 3 == 0,
            tags: <String>[tagVal, spirit, 'Craft Cocktail'],
          ),
        );
      }
    }
    return recipes;
  }
}
