import 'package:cocktails/models/cocktail.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';

@NowaGenerated()
class ExtraCocktails3 {
  static final List<Cocktail> list = _generateRecipes();

  static List<Cocktail> _generateRecipes() {
    final List<Cocktail> recipes = [];
    final List<String> baseSpirits = [
      'White Rum',
      'Gin',
      'Vodka',
      'Tequila',
      'Bourbon',
      'Cognac / Brandy',
      'Rye Whiskey',
      'Scotch Whiskey',
      'Mezcal',
      'Spiced Rum',
    ];
    final List<String> categories = [
      'Mocktails',
      'Classics',
      'Popular',
      'Tropical',
      'Martinis',
      'Refreshing',
    ];
    final List<String> glasses = [
      'Coupe Glass',
      'Rocks Glass',
      'Highball Glass',
      'Martini Glass',
      'Hurricane Glass',
      'Wine Glass',
      'Collins Glass',
      'Copper Mug',
    ];
    final List<Map<String, String>> descriptors = [
      {'prefix': 'Alpine', 'tag': 'Crisp'},
      {'prefix': 'Caribbean', 'tag': 'Tropical'},
      {'prefix': 'Metropolitan', 'tag': 'Urban'},
      {'prefix': 'Velvet', 'tag': 'Smooth'},
      {'prefix': 'Blossom', 'tag': 'Floral'},
      {'prefix': 'Amber', 'tag': 'Rich'},
      {'prefix': 'Oceanic', 'tag': 'Fresh'},
      {'prefix': 'Starry', 'tag': 'Night'},
      {'prefix': 'Fiesta', 'tag': 'Party'},
      {'prefix': 'Golden', 'tag': 'Premium'},
    ];
    final List<String> secondaryIngredients = [
      'Triple Sec / Cointreau',
      'Limoncello',
      'Blue Curaçao',
      'Peach Schnapps',
      'St-Germain / Elderflower Liqueur',
      'Amaretto',
      'Kahlúa / Coffee Liqueur',
      'Baileys Irish Cream',
      'Aperol',
      'Campari',
      'Dry Vermouth',
      'Sweet Vermouth',
    ];
    final List<String> juices = [
      'Pineapple Juice',
      'Cranberry Juice',
      'Lime Juice',
      'Lemon Juice',
      'Grapefruit Juice',
      'Orange Juice',
    ];
    final List<String> mixers = [
      'Club Soda',
      'Prosecco / Champagne',
      'Tonic Water',
      'Ginger Beer',
      'Ginger Ale',
    ];
    final List<String> syrups = [
      'Grenadine',
      'Orgeat (Almond Syrup)',
      'Honey-Ginger Syrup',
      'Agave Nectar',
      'Simple Syrup',
      'Honey Syrup',
    ];
    int idCount = 1;
    for (int i = 0; i < 11; i++) {
      if (recipes.length >= 105) {
        break;
      }
      for (int j = 0; j < 10; j++) {
        if (recipes.length >= 105) {
          break;
        }
        final spirit = baseSpirits[i % baseSpirits.length];
        final desc = descriptors[j % descriptors.length];
        final category = categories[(i + j * 2) % categories.length];
        final glass = glasses[(i * 3 + j) % glasses.length];
        final secondary =
            secondaryIngredients[(i + j) % secondaryIngredients.length];
        final juice = juices[(i * 2 + j) % juices.length];
        final mixer = mixers[(i + j * 3) % mixers.length];
        final syrup = syrups[(i * 3 + j) % syrups.length];
        final name =
            '${desc['prefix']} ${spirit} ${j % 2 == 0 ? 'Spritz' : 'Smash'}';
        final id =
            'ec3-${idCount++}-${spirit.toLowerCase().replaceAll(' ', '-').replaceAll('/', '')}';
        final String tagVal = desc['tag'] ?? 'Signature';
        recipes.add(
          Cocktail(
            id: id,
            name: name,
            imageUrl:
                'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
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
                '1. Muddle fresh mint or citrus in a shaker with ${syrup}.\n2. Add ${spirit}, ${secondary}, and ${juice} with ice and shake hard.\n3. Fine strain into a ${glass} and top with chilled ${mixer}.',
            garnish:
                'Garnish with a fresh mint sprig, citrus twist, or brandied cherry.',
            isPopular: (i + j) % 2 == 0,
            tags: <String>[tagVal, spirit, 'Signature Recipe'],
          ),
        );
      }
    }
    return recipes;
  }
}
