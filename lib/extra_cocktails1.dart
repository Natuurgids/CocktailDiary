import 'package:cocktails/models/cocktail.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';

@NowaGenerated()
class ExtraCocktails1 {
  static final List<Cocktail> list = _generateRecipes();

  static List<Cocktail> _generateRecipes() {
    final List<Cocktail> recipes = [];
    final List<String> baseSpirits = [
      'Gin',
      'Vodka',
      'White Rum',
      'Dark Rum',
      'Tequila',
      'Bourbon',
      'Rye Whiskey',
      'Scotch Whiskey',
      'Cognac / Brandy',
      'Mezcal',
    ];
    final List<String> categories = [
      'Classics',
      'Popular',
      'Tropical',
      'Martinis',
      'Refreshing',
      'Savory',
    ];
    final List<String> glasses = [
      'Rocks Glass',
      'Highball Glass',
      'Coupe Glass',
      'Martini Glass',
      'Hurricane Glass',
      'Collins Glass',
      'Wine Glass',
      'Copper Mug',
    ];
    final List<Map<String, String>> descriptors = [
      {'prefix': 'Royal', 'tag': 'Elegant'},
      {'prefix': 'Tropical', 'tag': 'Exotic'},
      {'prefix': 'Golden', 'tag': 'Rich'},
      {'prefix': 'Velvet', 'tag': 'Smooth'},
      {'prefix': 'Midnight', 'tag': 'Dark'},
      {'prefix': 'Ruby', 'tag': 'Berry'},
      {'prefix': 'Emerald', 'tag': 'Herbal'},
      {'prefix': 'Sapphire', 'tag': 'Crisp'},
      {'prefix': 'Sunset', 'tag': 'Fruity'},
      {'prefix': 'Breeze', 'tag': 'Refreshing'},
    ];
    final List<String> secondaryIngredients = [
      'Triple Sec / Cointreau',
      'Campari',
      'Sweet Vermouth',
      'Dry Vermouth',
      'Aperol',
      'Kahlúa / Coffee Liqueur',
      'Amaretto',
      'Baileys Irish Cream',
      'St-Germain / Elderflower Liqueur',
      'Limoncello',
      'Blue Curaçao',
      'Peach Schnapps',
    ];
    final List<String> juices = [
      'Lime Juice',
      'Lemon Juice',
      'Orange Juice',
      'Pineapple Juice',
      'Cranberry Juice',
      'Grapefruit Juice',
    ];
    final List<String> mixers = [
      'Club Soda',
      'Tonic Water',
      'Ginger Beer',
      'Ginger Ale',
      'Prosecco / Champagne',
    ];
    final List<String> syrups = [
      'Simple Syrup',
      'Honey Syrup',
      'Honey-Ginger Syrup',
      'Agave Nectar',
      'Grenadine',
      'Orgeat (Almond Syrup)',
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
        final category = categories[(i + j) % categories.length];
        final glass = glasses[(i * 2 + j) % glasses.length];
        final secondary =
            secondaryIngredients[(i + j * 3) % secondaryIngredients.length];
        final juice = juices[(i * 3 + j) % juices.length];
        final mixer = mixers[(i + j * 2) % mixers.length];
        final syrup = syrups[(i * 4 + j) % syrups.length];
        final name =
            '${desc['prefix']} ${spirit} ${j % 2 == 0 ? 'Sour' : 'Fizz'}';
        final id =
            'ec1-${idCount++}-${spirit.toLowerCase().replaceAll(' ', '-').replaceAll('/', '')}';
        final String tagVal = desc['tag'] ?? 'Special';
        recipes.add(
          Cocktail(
            id: id,
            name: name,
            imageUrl:
                'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
            category: category,
            glass: glass,
            ingredients: [
              CocktailIngredient(name: spirit, amount: '50 ml'),
              CocktailIngredient(name: secondary, amount: '20 ml'),
              CocktailIngredient(name: juice, amount: '25 ml'),
              CocktailIngredient(name: syrup, amount: '15 ml'),
              CocktailIngredient(name: mixer, amount: 'Top up'),
            ],
            instructions:
                '1. Add ${spirit}, ${secondary}, ${juice}, and ${syrup} to a shaker with ice.\n2. Shake hard for 15 seconds.\n3. Strain into a ${glass} filled with fresh ice and top with ${mixer}.',
            garnish:
                'Garnish with a fresh citrus wheel or fruit slice on the rim.',
            isPopular: (i + j) % 3 == 0,
            tags: <String>[tagVal, spirit, 'Custom Recipe'],
          ),
        );
      }
    }
    return recipes;
  }
}
