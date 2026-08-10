import 'package:cocktails/ingredient_category.dart';
import 'package:cocktails/models/cocktail.dart';
import 'package:cocktails/the8_rooftop_cocktails.dart';
import 'package:cocktails/extra_cocktails1.dart';
import 'package:cocktails/extra_cocktails2.dart';
import 'package:cocktails/extra_cocktails3.dart';
import 'package:cocktails/extra_cocktails4.dart';
import 'package:cocktails/tequila_cocktails.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class CocktailData {
  static const List<IngredientCategory> ingredientCategories = const [
    IngredientCategory(
      categoryName: 'Spirits & Base Liquors',
      ingredients: const [
        'White Rum',
        'Dark Rum',
        'Spiced Rum',
        'Gin',
        'Vodka',
        'Tequila',
        'Bourbon',
        'Rye Whiskey',
        'Scotch Whiskey',
        'Cognac / Brandy',
        'Mezcal',
        'Cachaça',
      ],
    ),
    IngredientCategory(
      categoryName: 'Liqueurs & Aperitifs',
      ingredients: const [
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
        'Maraschino Liqueur',
        'Absinthe',
        'Peach Schnapps',
        'Jägermeister',
        'Apple Schnapps',
      ],
    ),
    IngredientCategory(
      categoryName: 'Juices & Mixers',
      ingredients: const [
        'Lime Juice',
        'Lemon Juice',
        'Orange Juice',
        'Pineapple Juice',
        'Cranberry Juice',
        'Grapefruit Juice',
        'Tonic Water',
        'Club Soda',
        'Ginger Beer',
        'Ginger Ale',
        'Cola',
        'Prosecco / Champagne',
        'Tomato Juice',
      ],
    ),
    IngredientCategory(
      categoryName: 'Syrups & Sweeteners',
      ingredients: const [
        'Simple Syrup',
        'Honey Syrup',
        'Honey-Ginger Syrup',
        'Agave Nectar',
        'Grenadine',
        'Orgeat (Almond Syrup)',
        'Sugar Cube',
        'Maple Syrup',
      ],
    ),
    IngredientCategory(
      categoryName: 'Bitters & Aromatics',
      ingredients: const [
        'Angostura Bitters',
        'Orange Bitters',
        'Peychaud\'s Bitters',
      ],
    ),
    IngredientCategory(
      categoryName: 'Fresh & Garnishes',
      ingredients: const [
        'Fresh Mint Leaves',
        'Lime Wheel / Wedge',
        'Lemon Wheel / Twist',
        'Orange Slice / Peel',
        'Maraschino Cherry',
        'Green Olives',
        'Cucumber Slice',
        'Fresh Basil',
        'Nutmeg',
        'Salt',
        'Egg White',
        'Coffee Beans',
      ],
    ),
  ];

  static final List<Cocktail> cocktails = [
    ...The8RooftopCocktails.list,
    ..._baseCocktails,
    ...ExtraCocktails1.list,
    ...ExtraCocktails2.list,
    ...ExtraCocktails3.list,
    ...ExtraCocktails4.list,
    ...TequilaCocktails.list,
  ];

  static final List<Cocktail> _baseCocktails = [
    Cocktail(
      id: 'mojito',
      name: 'Mojito',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Tropical',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'White Rum', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '30 ml'),
        const CocktailIngredient(
          name: 'Fresh Mint Leaves',
          amount: '6-8 leaves',
        ),
        const CocktailIngredient(name: 'Simple Syrup', amount: '20 ml'),
        const CocktailIngredient(
          name: 'Club Soda',
          amount: 'Top up (approx 60 ml)',
        ),
      ],
      instructions:
          '1. Muddle fresh mint leaves gently with lime juice and simple syrup in a highball glass.\n2. Fill glass with crushed ice.\n3. Pour in white rum and stir gently.\n4. Top with club soda and stir to combine ingredients.',
      garnish:
          'Garnish with a slapped mint sprig and a fresh lime wheel on the rim.',
      isPopular: true,
      tags: ['Refreshing', 'Minty', 'Cuban', 'Classic'],
    ),
    Cocktail(
      id: 'margarita',
      name: 'Classic Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Classics',
      glass: 'Margarita / Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '25 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Salt', amount: 'For rim'),
      ],
      instructions:
          '1. Run a lime wedge around the outer rim of the glass and dip into coarse sea salt.\n2. Add tequila, triple sec, fresh lime juice, and agave nectar into a shaker with ice.\n3. Shake vigorously for 15 seconds until chilled.\n4. Double strain into the prepared glass filled with fresh ice.',
      garnish: 'Garnish with a fresh lime wheel on the rim.',
      isPopular: true,
      tags: ['Citrus', 'Tequila', 'Mexican', 'Classic'],
    ),
    Cocktail(
      id: 'old-fashioned',
      name: 'Old Fashioned',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Bourbon', amount: '60 ml'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '3 dashes'),
        const CocktailIngredient(name: 'Sugar Cube', amount: '1 cube'),
        const CocktailIngredient(
          name: 'Club Soda',
          amount: 'Splash (few drops)',
        ),
        const CocktailIngredient(
          name: 'Orange Slice / Peel',
          amount: '1 twist',
        ),
      ],
      instructions:
          '1. Place sugar cube in a rocks glass, saturate with Angostura bitters and add a splash of soda water.\n2. Muddle until sugar is nearly dissolved.\n3. Add a large ice cube and pour in half of the bourbon, stir smoothly.\n4. Pour in remaining bourbon and stir again for 20 seconds.',
      garnish:
          'Express oils from an orange peel over the top and drop the twist into the glass.',
      isPopular: true,
      tags: ['Strong', 'Whiskey', 'Spirit-forward', 'Classic'],
    ),
    Cocktail(
      id: 'espresso-martini',
      name: 'Espresso Martini',
      imageUrl:
          'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600',
      category: 'Martinis',
      glass: 'Martini / Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Vodka', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Kahlúa / Coffee Liqueur',
          amount: '20 ml',
        ),
        const CocktailIngredient(name: 'Simple Syrup', amount: '10 ml'),
        const CocktailIngredient(
          name: 'Coffee Beans',
          amount: '3 beans for garnish',
        ),
      ],
      instructions:
          '1. Brew a fresh shot of espresso coffee and let it cool slightly.\n2. Add vodka, Kahlúa, simple syrup, and cooled espresso to a shaker packed with ice.\n3. Shake hard and fast for 20 seconds to create a silky foam top.\n4. Fine-strain into a chilled martini glass.',
      garnish:
          'Float three coffee beans side-by-side in the center of the crema for health, wealth, and happiness.',
      isPopular: true,
      tags: ['Coffee', 'Energy', 'Modern Classic', 'Sweet'],
    ),
    Cocktail(
      id: 'negroni',
      name: 'Negroni',
      imageUrl:
          'https://images.unsplash.com/photo-1551538827-9c037cb4f32a?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Gin', amount: '30 ml'),
        const CocktailIngredient(name: 'Campari', amount: '30 ml'),
        const CocktailIngredient(name: 'Sweet Vermouth', amount: '30 ml'),
        const CocktailIngredient(name: 'Orange Slice / Peel', amount: '1 peel'),
      ],
      instructions:
          '1. Add gin, Campari, and sweet vermouth to a mixing glass filled with ice.\n2. Stir continuously for 30 seconds until well chilled and diluted.\n3. Strain into a rocks glass over a fresh large ice cube.',
      garnish:
          'Garnish with an orange peel express and twist or a fresh orange wheel.',
      isPopular: true,
      tags: ['Bitter', 'Italian', 'Aperitif', 'Classic'],
    ),
    Cocktail(
      id: 'whiskey-sour',
      name: 'Whiskey Sour',
      imageUrl:
          'https://images.unsplash.com/photo-1609951651556-5334e2706168?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Bourbon', amount: '50 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '20 ml'),
        const CocktailIngredient(
          name: 'Egg White',
          amount: '1 (optional for foam)',
        ),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
      ],
      instructions:
          '1. Add bourbon, lemon juice, simple syrup, and egg white into shaker without ice.\n2. Dry shake for 15 seconds to emulsify egg white.\n3. Add ice and shake hard for another 15 seconds.\n4. Double strain into a rocks glass filled with ice.',
      garnish:
          'Drop 2-3 drops of Angostura bitters on top of the foam and swirl gently with a cocktail pick.',
      isPopular: true,
      tags: ['Sour', 'Creamy', 'Whiskey', 'Classic'],
    ),
    Cocktail(
      id: 'pina-colada',
      name: 'Piña Colada',
      imageUrl:
          'https://images.unsplash.com/photo-1587223962930-cb7f31384c19?w=600',
      category: 'Tropical',
      glass: 'Hurricane Glass',
      ingredients: [
        const CocktailIngredient(name: 'White Rum', amount: '50 ml'),
        const CocktailIngredient(name: 'Pineapple Juice', amount: '90 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Maraschino Cherry', amount: '1 cherry'),
      ],
      instructions:
          '1. Combine white rum, pineapple juice, coconut cream, and lime juice in a blender with crushed ice.\n2. Blend on high until completely smooth and creamy.\n3. Pour into a tall hurricane glass.',
      garnish:
          'Garnish with a pineapple wedge, maraschino cherry, and a mini paper umbrella.',
      isPopular: true,
      tags: ['Tropical', 'Sweet', 'Creamy', 'Vacation'],
    ),
    Cocktail(
      id: 'aperol-spritz',
      name: 'Aperol Spritz',
      imageUrl:
          'https://images.unsplash.com/photo-1560512823-829485b8bf24?w=600',
      category: 'Refreshing',
      glass: 'Wine Glass',
      ingredients: [
        const CocktailIngredient(name: 'Aperol', amount: '60 ml'),
        const CocktailIngredient(name: 'Prosecco / Champagne', amount: '90 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '30 ml'),
        const CocktailIngredient(
          name: 'Orange Slice / Peel',
          amount: '1 slice',
        ),
      ],
      instructions:
          '1. Fill a large wine glass to the top with fresh ice cubes.\n2. Pour in Prosecco first, followed by Aperol.\n3. Top with a splash of club soda and give a quick single stir.',
      garnish: 'Garnish with a fresh, thick orange slice.',
      isPopular: true,
      tags: ['Sparkling', 'Italian', 'Aperitif', 'Low ABV'],
    ),
    Cocktail(
      id: 'daiquiri',
      name: 'Classic Daiquiri',
      imageUrl:
          'https://images.unsplash.com/photo-1536935338788-846bb9981813?w=600',
      category: 'Classics',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'White Rum', amount: '60 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '15 ml'),
      ],
      instructions:
          '1. Add white rum, fresh lime juice, and simple syrup into a shaker filled with ice.\n2. Shake vigorously for 15 seconds until ice-cold.\n3. Double strain into a pre-chilled coupe glass.',
      garnish: 'Garnish with a delicate lime wheel on the edge.',
      isPopular: true,
      tags: ['Rum', 'Citrus', 'Clean', 'Classic'],
    ),
    Cocktail(
      id: 'cosmopolitan',
      name: 'Cosmopolitan',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Martinis',
      glass: 'Martini Glass',
      ingredients: [
        const CocktailIngredient(name: 'Vodka', amount: '45 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '15 ml',
        ),
        const CocktailIngredient(name: 'Cranberry Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
      ],
      instructions:
          '1. Combine vodka, triple sec, cranberry juice, and lime juice in shaker with ice.\n2. Shake hard until chilled.\n3. Fine strain into a chilled martini glass.',
      garnish: 'Flame an orange peel over the drink and drop it in.',
      isPopular: true,
      tags: ['Fruity', 'Modern', 'Glamorous', 'Pink'],
    ),
    Cocktail(
      id: 'moscow-mule',
      name: 'Moscow Mule',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Refreshing',
      glass: 'Copper Mug',
      ingredients: [
        const CocktailIngredient(name: 'Vodka', amount: '50 ml'),
        const CocktailIngredient(name: 'Ginger Beer', amount: '120 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Lime Wheel / Wedge', amount: '1 wedge'),
      ],
      instructions:
          '1. Fill a copper mug with crushed ice.\n2. Pour in vodka and fresh lime juice.\n3. Top up with cold ginger beer and stir gently to combine.',
      garnish: 'Garnish with a squeezed lime wedge and a fresh mint sprig.',
      isPopular: true,
      tags: ['Spicy', 'Ginger', 'Refreshing', 'Popular'],
    ),
    Cocktail(
      id: 'manhattan',
      name: 'Manhattan',
      imageUrl:
          'https://images.unsplash.com/photo-1527061011665-3652c757a4d4?w=600',
      category: 'Classics',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Rye Whiskey', amount: '60 ml'),
        const CocktailIngredient(name: 'Sweet Vermouth', amount: '30 ml'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
        const CocktailIngredient(name: 'Maraschino Cherry', amount: '1 cherry'),
      ],
      instructions:
          '1. Add rye whiskey, sweet vermouth, and Angostura bitters into a mixing glass filled with ice.\n2. Stir gently for 30 seconds until cold and smooth.\n3. Strain into a chilled coupe or martini glass.',
      garnish: 'Garnish with a premium brandied or Luxardo cherry.',
      isPopular: true,
      tags: ['Whiskey', 'Elegant', 'Strong', 'Classic'],
    ),
    Cocktail(
      id: 'gin-tonic',
      name: 'Spanish Gin & Tonic',
      imageUrl:
          'https://images.unsplash.com/photo-1527061011665-3652c757a4d4?w=600',
      category: 'Refreshing',
      glass: 'Copa / Balloon Glass',
      ingredients: [
        const CocktailIngredient(name: 'Gin', amount: '50 ml'),
        const CocktailIngredient(name: 'Tonic Water', amount: '150 ml'),
        const CocktailIngredient(
          name: 'Lime Wheel / Wedge',
          amount: '2 wedges',
        ),
        const CocktailIngredient(name: 'Fresh Mint Leaves', amount: '1 sprig'),
      ],
      instructions:
          '1. Fill a balloon Copa glass completely with large ice cubes.\n2. Pour in gin over ice.\n3. Slowly pour in premium tonic water down a bar spoon to keep carbonation.\n4. Stir once gently from bottom to top.',
      garnish:
          'Decorate with lime wheels, fresh mint leaves, and optional juniper berries.',
      isPopular: true,
      tags: ['Botanical', 'Effervescent', 'Easy', 'Refreshing'],
    ),
    Cocktail(
      id: 'french-75',
      name: 'French 75',
      imageUrl:
          'https://images.unsplash.com/photo-1560512823-829485b8bf24?w=600',
      category: 'Classics',
      glass: 'Champagne Flute',
      ingredients: [
        const CocktailIngredient(name: 'Gin', amount: '30 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '15 ml'),
        const CocktailIngredient(name: 'Prosecco / Champagne', amount: '60 ml'),
      ],
      instructions:
          '1. Shake gin, fresh lemon juice, and simple syrup with ice in a cocktail shaker.\n2. Strain into a tall champagne flute.\n3. Top gently with chilled Prosecco or Champagne.',
      garnish: 'Garnish with a long, thin lemon twist inside or on rim.',
      isPopular: false,
      tags: ['Sparkling', 'Elegant', 'Celebration', 'Classy'],
    ),
    Cocktail(
      id: 'tom-collins',
      name: 'Tom Collins',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Refreshing',
      glass: 'Collins Glass',
      ingredients: [
        const CocktailIngredient(name: 'Gin', amount: '50 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '15 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '100 ml'),
        const CocktailIngredient(
          name: 'Lemon Wheel / Twist',
          amount: '1 wheel',
        ),
        const CocktailIngredient(name: 'Maraschino Cherry', amount: '1 cherry'),
      ],
      instructions:
          '1. Build directly in a highball or Collins glass with ice.\n2. Pour gin, lemon juice, and simple syrup.\n3. Stir well, then top up with club soda.',
      garnish: 'Decorate with a lemon wheel and a maraschino cherry on a pick.',
      isPopular: true,
      tags: ['Citrus', 'Bubbly', 'Summer', 'Classic'],
    ),
    Cocktail(
      id: 'bloody-mary',
      name: 'Bloody Mary',
      imageUrl:
          'https://images.unsplash.com/photo-1541544741938-0af808871cc0?w=600',
      category: 'Savory',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Vodka', amount: '50 ml'),
        const CocktailIngredient(name: 'Tomato Juice', amount: '120 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
        const CocktailIngredient(name: 'Salt', amount: '1 pinch'),
      ],
      instructions:
          '1. Rim highball glass with celery salt or rim spice mix.\n2. Combine vodka, tomato juice, lemon juice, horseradish, Worcestershire, Tabasco, salt, and pepper in glass with ice.\n3. Roll back and forth between two glasses with ice to mix without over-diluting.',
      garnish:
          'Garnish with a fresh celery stalk, lemon wedge, and a green olive.',
      isPopular: true,
      tags: ['Brunch', 'Savory', 'Spicy', 'Classic'],
    ),
    Cocktail(
      id: 'mai-tai',
      name: 'Mai Tai',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Tropical',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Dark Rum', amount: '30 ml'),
        const CocktailIngredient(name: 'White Rum', amount: '30 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '15 ml',
        ),
        const CocktailIngredient(
          name: 'Orgeat (Almond Syrup)',
          amount: '15 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Fresh Mint Leaves', amount: '1 sprig'),
      ],
      instructions:
          '1. Add white rum, triple sec, orgeat, and fresh lime juice into shaker with ice.\n2. Shake vigorously and pour unstrained into a rocks glass filled with crushed ice.\n3. Float dark rum gently on top of the crushed ice.',
      garnish:
          'Garnish lavishly with a mint sprig and spent lime shell half resembling a tropical island.',
      isPopular: true,
      tags: ['Tiki', 'Tropical', 'Exotic', 'Complex'],
    ),
    Cocktail(
      id: 'caipirinha',
      name: 'Caipirinha',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Tropical',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Cachaça', amount: '60 ml'),
        const CocktailIngredient(
          name: 'Lime Wheel / Wedge',
          amount: '1 whole lime chopped',
        ),
        const CocktailIngredient(name: 'Simple Syrup', amount: '20 ml'),
      ],
      instructions:
          '1. Cut 1 fresh lime into small wedges and place into rocks glass.\n2. Add simple syrup or 2 tsp sugar, and muddle firmly to release juice and lime oils.\n3. Fill glass with crushed ice and pour Cachaça over the ice.\n4. Stir thoroughly to disperse sugar and citrus.',
      garnish: 'Garnish with a lime wedge on the side of the glass.',
      isPopular: true,
      tags: ['Brazilian', 'Lime', 'Tart', 'Classic'],
    ),
    Cocktail(
      id: 'amaretto-sour',
      name: 'Amaretto Sour',
      imageUrl:
          'https://images.unsplash.com/photo-1609951651556-5334e2706168?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Amaretto', amount: '45 ml'),
        const CocktailIngredient(name: 'Bourbon', amount: '20 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '10 ml'),
        const CocktailIngredient(name: 'Egg White', amount: '1 white'),
      ],
      instructions:
          '1. Add amaretto, bourbon, lemon juice, simple syrup, and egg white to shaker.\n2. Dry shake without ice for 15 seconds.\n3. Add ice and wet shake until well chilled.\n4. Strain over fresh ice in a rocks glass.',
      garnish: 'Garnish with a maraschino cherry and lemon slice on a pick.',
      isPopular: true,
      tags: ['Sweet & Sour', 'Nutty', 'Smooth', 'Classic'],
    ),
    Cocktail(
      id: 'dark-and-stormy',
      name: 'Dark & Stormy',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Refreshing',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Dark Rum', amount: '60 ml'),
        const CocktailIngredient(name: 'Ginger Beer', amount: '100 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Lime Wheel / Wedge', amount: '1 wedge'),
      ],
      instructions:
          '1. Fill highball glass with ice cubes.\n2. Pour cold ginger beer and lime juice into glass first.\n3. Carefully float dark rum on top to create a two-toned stormy cloud effect.',
      garnish: 'Garnish with a fresh lime wedge on the rim.',
      isPopular: true,
      tags: ['Spicy', 'Rum', 'Bermudian', 'Refreshing'],
    ),
    Cocktail(
      id: 'dry-martini',
      name: 'Dry Martini',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Martinis',
      glass: 'Martini Glass',
      ingredients: [
        const CocktailIngredient(name: 'Gin', amount: '60 ml'),
        const CocktailIngredient(name: 'Dry Vermouth', amount: '10 ml'),
        const CocktailIngredient(name: 'Orange Bitters', amount: '1 dash'),
        const CocktailIngredient(name: 'Green Olives', amount: '1-3 olives'),
      ],
      instructions:
          '1. Add gin, dry vermouth, and orange bitters to a mixing glass filled with ice.\n2. Stir briskly for 30 seconds until ice cold.\n3. Fine strain into a frozen martini glass.',
      garnish:
          'Garnish with 3 green olives on a pick or an express lemon twist.',
      isPopular: true,
      tags: ['Iconic', 'Strong', 'Crisp', 'Classic'],
    ),
    Cocktail(
      id: 'limoncello-spritz',
      name: 'Limoncello Spritz',
      imageUrl:
          'https://images.unsplash.com/photo-1560512823-829485b8bf24?w=600',
      category: 'Refreshing',
      glass: 'Wine Glass',
      ingredients: [
        const CocktailIngredient(name: 'Limoncello', amount: '60 ml'),
        const CocktailIngredient(name: 'Prosecco / Champagne', amount: '90 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '30 ml'),
        const CocktailIngredient(name: 'Fresh Mint Leaves', amount: '1 sprig'),
        const CocktailIngredient(
          name: 'Lemon Wheel / Twist',
          amount: '1 slice',
        ),
      ],
      instructions:
          '1. Fill a balloon wine glass with ice.\n2. Pour Limoncello, then add chilled Prosecco.\n3. Top with a splash of soda water and stir gently.',
      garnish: 'Decorate with fresh lemon slices and a sprig of mint.',
      isPopular: true,
      tags: ['Citrus', 'Italian', 'Summer', 'Sweet'],
    ),
    Cocktail(
      id: 'tequila-sunrise',
      name: 'Tequila Sunrise',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Tropical',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Orange Juice', amount: '100 ml'),
        const CocktailIngredient(name: 'Grenadine', amount: '15 ml'),
        const CocktailIngredient(
          name: 'Orange Slice / Peel',
          amount: '1 slice',
        ),
        const CocktailIngredient(name: 'Maraschino Cherry', amount: '1 cherry'),
      ],
      instructions:
          '1. Pour tequila and orange juice into a highball glass filled with ice.\n2. Slowly drizzle grenadine down the inside edge of glass.\n3. Allow grenadine to sink to bottom without stirring, creating sunrise gradient.',
      garnish: 'Garnish with an orange slice and maraschino cherry.',
      isPopular: true,
      tags: ['Colorful', 'Fruity', 'Tequila', 'Classic'],
    ),
    Cocktail(
      id: 'boulevardier',
      name: 'Boulevardier',
      imageUrl:
          'https://images.unsplash.com/photo-1551538827-9c037cb4f32a?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Bourbon', amount: '45 ml'),
        const CocktailIngredient(name: 'Campari', amount: '30 ml'),
        const CocktailIngredient(name: 'Sweet Vermouth', amount: '30 ml'),
        const CocktailIngredient(
          name: 'Orange Slice / Peel',
          amount: '1 twist',
        ),
      ],
      instructions:
          '1. Combine bourbon, Campari, and sweet vermouth in a mixing glass with ice.\n2. Stir for 30 seconds until fully chilled.\n3. Strain into rocks glass with fresh ice.',
      garnish: 'Garnish with an orange twist.',
      isPopular: false,
      tags: ['Whiskey', 'Bitter-Sweet', 'Sophisticated', 'Classic'],
    ),
    Cocktail(
      id: 'virgin-mojito',
      name: 'Virgin Mojito (Mocktail)',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Mocktails',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(
          name: 'Fresh Mint Leaves',
          amount: '10 leaves',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '20 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '150 ml'),
        const CocktailIngredient(
          name: 'Lime Wheel / Wedge',
          amount: '2 wedges',
        ),
      ],
      instructions:
          '1. Muddle mint, lime juice, and simple syrup in a highball glass.\n2. Pack glass with crushed ice.\n3. Top up with cold club soda and stir thoroughly.',
      garnish: 'Garnish with mint sprig and lime wheels.',
      isPopular: true,
      tags: ['Non-Alcoholic', 'Refreshing', 'Minty', 'Zero-Proof'],
    ),
    Cocktail(
      id: 'bees-knees',
      name: 'Bees Knees',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Classics',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Gin', amount: '50 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Honey Syrup', amount: '20 ml'),
      ],
      instructions:
          '1. Add Gin, fresh lemon juice, and honey syrup into a shaker with ice.\n2. Shake vigorously until well chilled.\n3. Double strain into a chilled coupe glass.',
      garnish: 'Garnish with a lemon twist or lemon wheel.',
      isPopular: true,
      tags: ['Gin', 'Honey', 'Citrus', 'Classic'],
    ),
    Cocktail(
      id: 'jagerita',
      name: 'Jägerita',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Refreshing',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Jägermeister', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '25 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '15 ml'),
      ],
      instructions:
          '1. Add Jägermeister, Triple Sec, fresh lime juice, and simple syrup to a shaker with ice.\n2. Shake well for 15 seconds.\n3. Strain into a rocks glass over fresh ice.',
      garnish: 'Garnish with a lime wheel or wedge.',
      isPopular: false,
      tags: ['Herbal', 'Citrus', 'Jägermeister', 'Modern'],
    ),
    Cocktail(
      id: 'surfer-on-acid',
      name: 'Surfer on Acid',
      imageUrl:
          'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600',
      category: 'Tropical',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Jägermeister', amount: '30 ml'),
        const CocktailIngredient(name: 'Dark Rum', amount: '30 ml'),
        const CocktailIngredient(name: 'Pineapple Juice', amount: '30 ml'),
        const CocktailIngredient(
          name: 'Orgeat (Almond Syrup)',
          amount: '15 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
      ],
      instructions:
          '1. Fill a cocktail shaker with ice.\n2. Add Jägermeister, dark rum, pineapple juice, almond syrup, and lime juice.\n3. Shake hard and strain into a glass filled with crushed ice.',
      garnish: 'Garnish with a pineapple wedge and a lime wheel.',
      isPopular: false,
      tags: ['Herbal', 'Tropical', 'Pineapple', 'Party'],
    ),
    Cocktail(
      id: 'jungle-bird',
      name: 'Jungle Bird',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Tropical',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Dark Rum', amount: '45 ml'),
        const CocktailIngredient(name: 'Campari', amount: '20 ml'),
        const CocktailIngredient(name: 'Pineapple Juice', amount: '45 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '15 ml'),
      ],
      instructions:
          '1. Add dark rum, Campari, pineapple juice, lime juice, and simple syrup into a shaker with ice.\n2. Shake until chilled.\n3. Strain into a rocks glass filled with fresh ice.',
      garnish: 'Garnish with pineapple leaves and a lime wheel.',
      isPopular: true,
      tags: ['Tiki', 'Bitter-Sweet', 'Tropical', 'Rum'],
    ),
    Cocktail(
      id: 'cuba-libre',
      name: 'Cuba Libre',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Refreshing',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'White Rum', amount: '50 ml'),
        const CocktailIngredient(name: 'Cola', amount: '120 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
      ],
      instructions:
          '1. Fill a highball glass with ice.\n2. Squeeze lime juice into the glass.\n3. Add white rum and top up with cold cola.\n4. Stir gently.',
      garnish: 'Garnish with fresh lime wedges.',
      isPopular: true,
      tags: ['Rum', 'Cola', 'Easy', 'Classic'],
    ),
    Cocktail(
      id: 'penicillin',
      name: 'Penicillin',
      imageUrl:
          'https://images.unsplash.com/photo-1609951651556-5334e2706168?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Scotch Whiskey', amount: '60 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '22 ml'),
        const CocktailIngredient(name: 'Honey-Ginger Syrup', amount: '20 ml'),
      ],
      instructions:
          '1. Add Scotch whiskey, fresh lemon juice, and honey-ginger syrup into a shaker filled with ice.\n2. Shake vigorously until well chilled.\n3. Strain into a rocks glass over a large ice cube.',
      garnish: 'Garnish with candied ginger or a lemon wheel.',
      isPopular: true,
      tags: ['Whiskey', 'Ginger', 'Smoky', 'Modern Classic'],
    ),
    Cocktail(
      id: 'paloma',
      name: 'Paloma',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Refreshing',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '10 ml'),
        const CocktailIngredient(name: 'Grapefruit Juice', amount: '60 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '60 ml'),
      ],
      instructions:
          '1. Rim a highball glass with salt.\n2. Add tequila, lime juice, simple syrup, and grapefruit juice with ice.\n3. Top with club soda and stir gently.',
      garnish: 'Garnish with a fresh grapefruit wedge or lime slice.',
      isPopular: true,
      tags: ['Tequila', 'Grapefruit', 'Refreshing', 'Mexican'],
    ),
    Cocktail(
      id: 'sex-on-the-beach',
      name: 'Sex on the Beach',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Tropical',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Vodka', amount: '40 ml'),
        const CocktailIngredient(name: 'Peach Schnapps', amount: '20 ml'),
        const CocktailIngredient(name: 'Orange Juice', amount: '40 ml'),
        const CocktailIngredient(name: 'Cranberry Juice', amount: '40 ml'),
      ],
      instructions:
          '1. Fill a highball glass with ice.\n2. Pour vodka, peach schnapps, and orange juice.\n3. Top with cranberry juice for a layered effect.',
      garnish: 'Garnish with an orange slice and a maraschino cherry.',
      isPopular: true,
      tags: ['Fruity', 'Vodka', 'Sweet', 'Party'],
    ),
    Cocktail(
      id: 'appletini',
      name: 'Appletini',
      imageUrl:
          'https://images.unsplash.com/photo-1545454675-3531b543be5d?w=600',
      category: 'Martinis',
      glass: 'Martini Glass',
      ingredients: [
        const CocktailIngredient(name: 'Vodka', amount: '40 ml'),
        const CocktailIngredient(name: 'Apple Schnapps', amount: '15 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '15 ml',
        ),
        const CocktailIngredient(name: 'Lemon Juice', amount: '15 ml'),
      ],
      instructions:
          '1. Add vodka, apple schnapps, triple sec, and fresh lemon juice to a shaker filled with ice.\n2. Shake hard for 15 seconds.\n3. Fine strain into a chilled martini glass.',
      garnish: 'Garnish with a thin green apple slice.',
      isPopular: true,
      tags: ['Apple', 'Martini', 'Sweet & Sour', 'Crisp'],
    ),
  ];

  static List<String> getAllIngredientNames() {
    final Set<String> names = {};
    for (var cat in ingredientCategories) {
      names.addAll(cat.ingredients);
    }
    return names.toList()..sort();
  }
}
