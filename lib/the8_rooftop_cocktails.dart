import 'package:cocktails/models/cocktail.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class The8RooftopCocktails {
  static final List<Cocktail> list = [
    const Cocktail(
      id: 'the-8-rooftop-signature',
      name: 'The 8 Rooftop Signature',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Refreshing',
      glass: 'Wine Glass',
      ingredients: const [
        CocktailIngredient(name: 'Gin', amount: '45 ml'),
        CocktailIngredient(
          name: 'St-Germain / Elderflower Liqueur',
          amount: '20 ml',
        ),
        CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        CocktailIngredient(name: 'Simple Syrup', amount: '10 ml'),
        CocktailIngredient(name: 'Prosecco / Champagne', amount: '60 ml'),
        CocktailIngredient(name: 'Cucumber Slice', amount: '2 slices'),
        CocktailIngredient(name: 'Fresh Mint Leaves', amount: '1 sprig'),
      ],
      instructions:
          '1. Muddle cucumber slices gently in a shaker.\n2. Add gin, St-Germain elderflower liqueur, fresh lime juice, and simple syrup with ice.\n3. Shake lightly and double strain into a large wine glass packed with fresh ice.\n4. Top with chilled Prosecco and stir gently once.',
      garnish:
          'Garnish with a slapped fresh mint sprig and a thin cucumber ribbon.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Rooftop',
        'Signature',
        'Refreshing',
        'Sparkling',
      ],
    ),
    const Cocktail(
      id: 'brussels-skyline-sunset',
      name: 'Brussels Skyline Sunset',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Tropical',
      glass: 'Hurricane Glass',
      ingredients: const [
        CocktailIngredient(name: 'Vodka', amount: '45 ml'),
        CocktailIngredient(name: 'Aperol', amount: '20 ml'),
        CocktailIngredient(name: 'Pineapple Juice', amount: '40 ml'),
        CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        CocktailIngredient(name: 'Grenadine', amount: '10 ml'),
        CocktailIngredient(name: 'Prosecco / Champagne', amount: '30 ml'),
      ],
      instructions:
          '1. Combine vodka, Aperol, pineapple juice, and fresh lime juice in a cocktail shaker filled with ice.\n2. Shake hard for 15 seconds until chilled.\n3. Strain into a tall hurricane glass filled with ice.\n4. Slowly drizzle grenadine down the side to settle at the bottom, then top up with a splash of Prosecco.',
      garnish: 'Garnish with a fresh orange slice and maraschino cherry.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Sunset',
        'Signature',
        'Tropical',
      ],
    ),
    const Cocktail(
      id: 'atomium-spritz',
      name: 'Atomium Spritz',
      imageUrl:
          'https://images.unsplash.com/photo-1560512823-829485b8bf24?w=600',
      category: 'Refreshing',
      glass: 'Copa / Balloon Glass',
      ingredients: const [
        CocktailIngredient(name: 'Gin', amount: '40 ml'),
        CocktailIngredient(name: 'Blue Curaçao', amount: '15 ml'),
        CocktailIngredient(name: 'Lemon Juice', amount: '15 ml'),
        CocktailIngredient(name: 'Tonic Water', amount: '90 ml'),
        CocktailIngredient(name: 'Prosecco / Champagne', amount: '45 ml'),
      ],
      instructions:
          '1. Fill a balloon Copa glass completely with fresh ice cubes.\n2. Pour in gin, blue curaçao, and fresh lemon juice.\n3. Top with tonic water and chilled Prosecco.\n4. Stir gently from the bottom with a bar spoon to combine without losing effervescence.',
      garnish: 'Garnish with a lemon wheel and a sprig of fresh mint.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Atomium',
        'Signature',
        'Spritz',
        'Sparkling',
      ],
    ),
    const Cocktail(
      id: 'grand-place-sour',
      name: 'Grand Place Sour',
      imageUrl:
          'https://images.unsplash.com/photo-1609951651556-5334e2706168?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: const [
        CocktailIngredient(name: 'Bourbon', amount: '45 ml'),
        CocktailIngredient(name: 'Amaretto', amount: '20 ml'),
        CocktailIngredient(name: 'Lemon Juice', amount: '25 ml'),
        CocktailIngredient(name: 'Honey-Ginger Syrup', amount: '15 ml'),
        CocktailIngredient(name: 'Egg White', amount: '1 white'),
        CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
      ],
      instructions:
          '1. Add bourbon, amaretto, fresh lemon juice, honey-ginger syrup, and egg white to shaker without ice.\n2. Dry shake vigorously for 15 seconds to create a silky foam.\n3. Add ice and wet shake hard for another 15 seconds.\n4. Fine strain into a rocks glass over a large ice cube.',
      garnish:
          'Garnish with 2 dashes of Angostura bitters swirled into the foam and a lemon twist.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Grand Place',
        'Signature',
        'Sour',
        'Bourbon',
      ],
    ),
    const Cocktail(
      id: 'belgian-chocolate-espresso-martini',
      name: 'Belgian Chocolate Espresso Martini',
      imageUrl:
          'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600',
      category: 'Martinis',
      glass: 'Martini / Coupe Glass',
      ingredients: const [
        CocktailIngredient(name: 'Vodka', amount: '40 ml'),
        CocktailIngredient(name: 'Kahlúa / Coffee Liqueur', amount: '20 ml'),
        CocktailIngredient(name: 'Baileys Irish Cream', amount: '15 ml'),
        CocktailIngredient(name: 'Simple Syrup', amount: '10 ml'),
        CocktailIngredient(name: 'Coffee Beans', amount: '3 beans'),
      ],
      instructions:
          '1. Prepare a fresh shot of espresso and let it cool slightly.\n2. Add vodka, Kahlúa, Baileys Irish Cream, simple syrup, and cooled espresso to a shaker packed with ice.\n3. Shake hard and fast for 20 seconds to create a velvety, rich foam.\n4. Fine strain into a chilled martini glass.',
      garnish:
          'Garnish with three floated coffee beans and fine dark Belgian chocolate dust.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Belgian Chocolate',
        'Signature',
        'Coffee',
        'Martini',
      ],
    ),
    const Cocktail(
      id: 'rooftop-velvet-passion',
      name: 'Rooftop Velvet Passion',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Tropical',
      glass: 'Margarita / Coupe Glass',
      ingredients: const [
        CocktailIngredient(name: 'Tequila', amount: '45 ml'),
        CocktailIngredient(name: 'Triple Sec / Cointreau', amount: '20 ml'),
        CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        CocktailIngredient(name: 'Agave Nectar', amount: '15 ml'),
        CocktailIngredient(name: 'Orange Juice', amount: '30 ml'),
        CocktailIngredient(name: 'Salt', amount: 'For rim'),
      ],
      instructions:
          '1. Rim a coupe or margarita glass with coarse salt or chili salt.\n2. Add tequila, triple sec, lime juice, agave nectar, and fresh orange juice to a shaker with ice.\n3. Shake hard for 15 seconds until well chilled.\n4. Strain into the prepared glass.',
      garnish: 'Garnish with a fresh lime wheel and orange peel twist.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Passion',
        'Signature',
        'Margarita',
        'Tequila',
      ],
    ),
    const Cocktail(
      id: 'manneken-pis-cooler',
      name: 'Manneken Pis Cooler',
      imageUrl:
          'https://images.unsplash.com/photo-1536935338788-846bb9981813?w=600',
      category: 'Refreshing',
      glass: 'Highball Glass',
      ingredients: const [
        CocktailIngredient(name: 'White Rum', amount: '30 ml'),
        CocktailIngredient(name: 'Dark Rum', amount: '20 ml'),
        CocktailIngredient(name: 'Pineapple Juice', amount: '60 ml'),
        CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        CocktailIngredient(name: 'Orgeat (Almond Syrup)', amount: '15 ml'),
        CocktailIngredient(name: 'Club Soda', amount: '40 ml'),
      ],
      instructions:
          '1. Add white rum, dark rum, pineapple juice, fresh lime juice, and orgeat to shaker with ice.\n2. Shake vigorously for 15 seconds.\n3. Strain into a highball glass packed with crushed ice.\n4. Top up with cold club soda and stir gently.',
      garnish: 'Garnish with a pineapple leaf, lime wedge, and mint sprig.',
      isPopular: false,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Cooler',
        'Signature',
        'Rum',
        'Tiki',
      ],
    ),
    const Cocktail(
      id: 'brussels-rooftop-mule',
      name: 'Brussels Rooftop Mule',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Refreshing',
      glass: 'Copper Mug',
      ingredients: const [
        CocktailIngredient(name: 'Vodka', amount: '50 ml'),
        CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        CocktailIngredient(name: 'Honey-Ginger Syrup', amount: '10 ml'),
        CocktailIngredient(name: 'Ginger Beer', amount: '120 ml'),
        CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
        CocktailIngredient(name: 'Fresh Mint Leaves', amount: '1 sprig'),
      ],
      instructions:
          '1. Fill a copper mug with crushed ice.\n2. Pour in vodka, fresh lime juice, and honey-ginger syrup.\n3. Top up with cold ginger beer and stir gently.\n4. Add 2 dashes of Angostura bitters on top.',
      garnish: 'Garnish with a fresh lime wedge and a slapped sprig of mint.',
      isPopular: true,
      tags: const [
        'The 8 Rooftop',
        'Brussels',
        'Mule',
        'Signature',
        'Ginger',
        'Refreshing',
      ],
    ),
  ];
}
