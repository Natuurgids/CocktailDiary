import 'package:cocktails/models/cocktail.dart';
import 'package:cocktails/models/cocktail_ingredient.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class TequilaCocktails {
  static final List<Cocktail> list = [
    Cocktail(
      id: 'teq-classic-margarita',
      name: 'Classic Tequila Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Classics',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '25 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Salt', amount: 'Salt rim'),
      ],
      instructions:
          '1. Salt the rim of a margarita or coupe glass.\n2. Shake tequila, triple sec, fresh lime juice, and agave nectar with ice.\n3. Double strain over fresh ice.',
      garnish: 'Fresh lime wheel and salt rim.',
      isPopular: true,
      tags: ['Tequila', 'Margarita', 'Popular', 'Citrus'],
    ),
    Cocktail(
      id: 'teq-tommys-margarita',
      name: 'Tommy\'s Agave Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Classics',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '60 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '15 ml'),
      ],
      instructions:
          '1. Combine tequila, fresh lime juice, and agave nectar in shaker with ice.\n2. Shake vigorously for 15 seconds.\n3. Strain into rocks glass with fresh ice.',
      garnish: 'Lime wheel.',
      isPopular: true,
      tags: ['Tequila', 'San Francisco', 'Popular', 'Agave'],
    ),
    Cocktail(
      id: 'teq-spicy-jalapeno-margarita',
      name: 'Spicy Jalapeño Tequila Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '25 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Salt', amount: 'Chili salt rim'),
      ],
      instructions:
          '1. Muddle 2 fresh jalapeño slices in shaker.\n2. Add tequila, triple sec, lime juice, and agave nectar with ice.\n3. Shake hard and fine strain over fresh ice in a chili-salted glass.',
      garnish: 'Jalapeño wheel and lime wedge.',
      isPopular: true,
      tags: ['Tequila', 'Spicy', 'Popular', 'Jalapeño'],
    ),
    Cocktail(
      id: 'teq-paloma-supreme',
      name: 'Popular Tequila Paloma',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Grapefruit Juice', amount: '60 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '60 ml'),
      ],
      instructions:
          '1. Salt the rim of a highball glass.\n2. Combine tequila, grapefruit juice, lime juice, and agave with ice.\n3. Top with cold club soda and stir gently.',
      garnish: 'Fresh grapefruit slice and salted rim.',
      isPopular: true,
      tags: ['Tequila', 'Grapefruit', 'Popular', 'Mexican'],
    ),
    Cocktail(
      id: 'teq-tequila-sunrise-star',
      name: 'Popular Tequila Sunrise',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Orange Juice', amount: '120 ml'),
        const CocktailIngredient(name: 'Grenadine', amount: '15 ml'),
      ],
      instructions:
          '1. Fill highball glass with ice and pour tequila and orange juice.\n2. Slowly pour grenadine down inside edge to create sunrise gradient.\n3. Serve unstirred.',
      garnish: 'Orange wheel and maraschino cherry.',
      isPopular: true,
      tags: ['Tequila', 'Sunrise', 'Popular', 'Fruity'],
    ),
    Cocktail(
      id: 'teq-mexican-mule',
      name: 'Mexican Tequila Mule',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Popular',
      glass: 'Copper Mug',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Ginger Beer', amount: '120 ml'),
      ],
      instructions:
          '1. Pack copper mug with crushed ice.\n2. Add tequila and fresh lime juice.\n3. Top with spicy ginger beer and stir softly.',
      garnish: 'Lime wedge and mint sprig.',
      isPopular: true,
      tags: ['Tequila', 'Ginger', 'Popular', 'Mule'],
    ),
    Cocktail(
      id: 'teq-el-diablo-star',
      name: 'El Diablo Tequila Refresher',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '45 ml'),
        const CocktailIngredient(name: 'Grenadine', amount: '15 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Ginger Beer', amount: '100 ml'),
      ],
      instructions:
          '1. Shake tequila, lime juice, and grenadine with ice.\n2. Strain into highball glass filled with ice.\n3. Top up with ginger beer.',
      garnish: 'Lime wheel.',
      isPopular: true,
      tags: ['Tequila', 'Ginger', 'Popular', 'Berries'],
    ),
    Cocktail(
      id: 'teq-matador-gold',
      name: 'Matador Tequila Pineapple',
      imageUrl:
          'https://images.unsplash.com/photo-1587223962930-cb7f31384c19?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Pineapple Juice', amount: '75 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
      ],
      instructions:
          '1. Shake tequila, pineapple juice, and fresh lime juice with ice.\n2. Strain over ice into rocks glass.',
      garnish: 'Pineapple wedge.',
      isPopular: true,
      tags: ['Tequila', 'Pineapple', 'Popular', 'Tropical'],
    ),
    Cocktail(
      id: 'teq-oaxacan-old-fashioned',
      name: 'Smoky Oaxacan Tequila Old Fashioned',
      imageUrl:
          'https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '45 ml'),
        const CocktailIngredient(name: 'Mezcal', amount: '15 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
      ],
      instructions:
          '1. Stir tequila, mezcal, agave nectar, and bitters in mixing glass with ice.\n2. Strain over a large ice cube.',
      garnish: 'Flamed orange peel.',
      isPopular: true,
      tags: ['Tequila', 'Mezcal', 'Popular', 'Smoky'],
    ),
    Cocktail(
      id: 'teq-watermelon-margarita',
      name: 'Fresh Watermelon Tequila Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '20 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
      ],
      instructions:
          '1. Muddle fresh watermelon chunks in shaker.\n2. Add tequila, triple sec, lime juice, and agave with ice.\n3. Shake hard and strain over ice.',
      garnish: 'Watermelon wedge and lime slice.',
      isPopular: true,
      tags: ['Tequila', 'Watermelon', 'Popular', 'Summer'],
    ),
    Cocktail(
      id: 'teq-mango-margarita',
      name: 'Sweet Mango Tequila Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '20 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
      ],
      instructions:
          '1. Blend tequila, mango puree, triple sec, lime juice, and agave nectar with ice until smooth.\n2. Pour into coupe or margarita glass.',
      garnish: 'Fresh mango slice on rim.',
      isPopular: true,
      tags: ['Tequila', 'Mango', 'Popular', 'Tropical'],
    ),
    Cocktail(
      id: 'teq-strawberry-margarita',
      name: 'Strawberry Tequila Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '20 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '10 ml'),
      ],
      instructions:
          '1. Muddle fresh strawberries in shaker.\n2. Add tequila, triple sec, lime juice, and syrup with ice.\n3. Shake and strain into glass.',
      garnish: 'Fresh strawberry slice.',
      isPopular: true,
      tags: ['Tequila', 'Strawberry', 'Popular', 'Sweet'],
    ),
    Cocktail(
      id: 'teq-coconut-margarita',
      name: 'Creamy Coconut Tequila Margarita',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(
          name: 'Triple Sec / Cointreau',
          amount: '20 ml',
        ),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
      ],
      instructions:
          '1. Shake tequila, coconut cream, triple sec, lime juice, and agave with ice.\n2. Strain into rocks glass over ice.',
      garnish: 'Toasted coconut flake rim and lime wheel.',
      isPopular: true,
      tags: ['Tequila', 'Coconut', 'Popular', 'Creamy'],
    ),
    Cocktail(
      id: 'teq-passionfruit-margarita',
      name: 'Passionfruit Tequila Sunset',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '15 ml'),
      ],
      instructions:
          '1. Shake tequila, passionfruit puree/syrup, lime juice, and agave with ice.\n2. Double strain into chilled coupe glass.',
      garnish: 'Half passionfruit on top.',
      isPopular: true,
      tags: ['Tequila', 'Passionfruit', 'Popular', 'Exotic'],
    ),
    Cocktail(
      id: 'teq-blood-orange-margarita',
      name: 'Blood Orange Tequila Sparkler',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Orange Juice', amount: '45 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: 'Splash'),
      ],
      instructions:
          '1. Shake tequila, blood orange juice, lime juice, and agave with ice.\n2. Strain into highball glass filled with ice and top with soda.',
      garnish: 'Blood orange wheel.',
      isPopular: true,
      tags: ['Tequila', 'Blood Orange', 'Popular', 'Citrus'],
    ),
    Cocktail(
      id: 'teq-tequila-sour',
      name: 'Foamy Tequila Sour',
      imageUrl:
          'https://images.unsplash.com/photo-1609951651556-5334e2706168?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lemon Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '15 ml'),
        const CocktailIngredient(name: 'Egg White', amount: '1 egg white'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
      ],
      instructions:
          '1. Dry shake tequila, lemon juice, agave nectar, and egg white without ice.\n2. Add ice and wet shake vigorously.\n3. Double strain into rocks glass and garnish with bitters.',
      garnish: 'Angostura bitters swirl on foam.',
      isPopular: true,
      tags: ['Tequila', 'Sour', 'Popular', 'Foamy'],
    ),
    Cocktail(
      id: 'teq-cantarito',
      name: 'Cantarito Tequila Citrus',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Orange Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Grapefruit Juice', amount: '30 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '60 ml'),
        const CocktailIngredient(name: 'Salt', amount: 'Pinch'),
      ],
      instructions:
          '1. Combine tequila, orange juice, grapefruit juice, lime juice, and pinch of salt with ice in glass.\n2. Top up with soda and stir.',
      garnish: 'Grapefruit, orange, and lime wedges.',
      isPopular: true,
      tags: ['Tequila', 'Citrus', 'Popular', 'Jalisco'],
    ),
    Cocktail(
      id: 'teq-batanga',
      name: 'Batanga Tequila & Cola',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Cola', amount: '120 ml'),
        const CocktailIngredient(name: 'Salt', amount: 'Salt rim'),
      ],
      instructions:
          '1. Salt the rim of a highball glass filled with ice.\n2. Squeeze lime juice, add tequila, and top with cola.\n3. Stir with a knife as tradition dictates.',
      garnish: 'Salt rim and lime wedge.',
      isPopular: true,
      tags: ['Tequila', 'Cola', 'Popular', 'Classic'],
    ),
    Cocktail(
      id: 'teq-rosita',
      name: 'Rosita Tequila Aperitif',
      imageUrl:
          'https://images.unsplash.com/photo-1551538827-9c037cb4f32a?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '45 ml'),
        const CocktailIngredient(name: 'Campari', amount: '15 ml'),
        const CocktailIngredient(name: 'Sweet Vermouth', amount: '15 ml'),
        const CocktailIngredient(name: 'Dry Vermouth', amount: '15 ml'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '1 dash'),
      ],
      instructions:
          '1. Combine tequila, Campari, sweet vermouth, dry vermouth, and bitters in mixing glass with ice.\n2. Stir until cold and strain into rocks glass over ice.',
      garnish: 'Lemon peel twist.',
      isPopular: true,
      tags: ['Tequila', 'Bitter-Sweet', 'Popular', 'Negroni Family'],
    ),
    Cocktail(
      id: 'teq-siesta',
      name: 'Siesta Tequila Cocktail',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Coupe Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '45 ml'),
        const CocktailIngredient(name: 'Campari', amount: '15 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Grapefruit Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Simple Syrup', amount: '15 ml'),
      ],
      instructions:
          '1. Shake tequila, Campari, lime juice, grapefruit juice, and simple syrup with ice.\n2. Fine strain into coupe glass.',
      garnish: 'Grapefruit wheel.',
      isPopular: true,
      tags: ['Tequila', 'Modern Classic', 'Popular', 'Campari'],
    ),
    Cocktail(
      id: 'teq-mexican-firing-squad',
      name: 'Mexican Firing Squad Tequila',
      imageUrl:
          'https://images.unsplash.com/photo-1556881286-fc6915169721?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '60 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '22 ml'),
        const CocktailIngredient(name: 'Grenadine', amount: '22 ml'),
        const CocktailIngredient(name: 'Angostura Bitters', amount: '2 dashes'),
      ],
      instructions:
          '1. Shake tequila, fresh lime juice, grenadine, and Angostura bitters with ice.\n2. Strain into rocks glass with fresh ice.',
      garnish: 'Lime wheel.',
      isPopular: true,
      tags: ['Tequila', 'Popular', 'Grenadine', 'Tart'],
    ),
    Cocktail(
      id: 'teq-agave-smash',
      name: 'Fresh Agave Mint Tequila Smash',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '60 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '25 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '15 ml'),
        const CocktailIngredient(name: 'Fresh Mint Leaves', amount: '8 leaves'),
      ],
      instructions:
          '1. Muddle mint leaves with lime juice and agave in shaker.\n2. Add tequila and ice, shake hard.\n3. Double strain over ice.',
      garnish: 'Slapped mint sprig and lime wedge.',
      isPopular: true,
      tags: ['Tequila', 'Mint', 'Popular', 'Smash'],
    ),
    Cocktail(
      id: 'teq-pineapple-jalapeno',
      name: 'Pineapple Jalapeño Tequila Smash',
      imageUrl:
          'https://images.unsplash.com/photo-1587223962930-cb7f31384c19?w=600',
      category: 'Popular',
      glass: 'Rocks Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Pineapple Juice', amount: '60 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
      ],
      instructions:
          '1. Muddle 1 jalapeño slice in shaker.\n2. Add tequila, pineapple juice, lime juice, and agave with ice.\n3. Shake and strain over ice.',
      garnish: 'Pineapple leaf and jalapeño slice.',
      isPopular: true,
      tags: ['Tequila', 'Pineapple', 'Spicy', 'Popular'],
    ),
    Cocktail(
      id: 'teq-cucumber-cooler',
      name: 'Cucumber Tequila Highball',
      imageUrl:
          'https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600',
      category: 'Popular',
      glass: 'Highball Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '15 ml'),
        const CocktailIngredient(name: 'Cucumber Slice', amount: '3 slices'),
        const CocktailIngredient(name: 'Club Soda', amount: '90 ml'),
      ],
      instructions:
          '1. Muddle cucumber slices with lime and agave in shaker.\n2. Add tequila and ice, shake hard.\n3. Strain into highball glass filled with ice and top with soda.',
      garnish: 'Long cucumber ribbon.',
      isPopular: true,
      tags: ['Tequila', 'Cucumber', 'Popular', 'Crisp'],
    ),
    Cocktail(
      id: 'teq-tequila-spritz',
      name: 'Sparkling Tequila Prosecco Spritz',
      imageUrl:
          'https://images.unsplash.com/photo-1560512823-829485b8bf24?w=600',
      category: 'Popular',
      glass: 'Wine Glass',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '45 ml'),
        const CocktailIngredient(name: 'Prosecco / Champagne', amount: '75 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '15 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Club Soda', amount: '30 ml'),
      ],
      instructions:
          '1. Fill a wine glass with ice.\n2. Shake tequila, lime juice, and agave nectar with ice and strain into glass.\n3. Top with Prosecco and club soda.',
      garnish: 'Lime wheel and mint sprig.',
      isPopular: true,
      tags: ['Tequila', 'Spritz', 'Popular', 'Sparkling'],
    ),
    Cocktail(
      id: 'teq-jalisco-mule',
      name: 'Jalisco Ginger Tequila Mule',
      imageUrl:
          'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600',
      category: 'Popular',
      glass: 'Copper Mug',
      ingredients: [
        const CocktailIngredient(name: 'Tequila', amount: '50 ml'),
        const CocktailIngredient(name: 'Lime Juice', amount: '20 ml'),
        const CocktailIngredient(name: 'Agave Nectar', amount: '10 ml'),
        const CocktailIngredient(name: 'Ginger Beer', amount: '100 ml'),
      ],
      instructions:
          '1. Fill copper mug with crushed ice.\n2. Add tequila, lime juice, and agave nectar.\n3. Top with cold ginger beer and stir softly.',
      garnish: 'Lime wheel and slapped mint sprig.',
      isPopular: true,
      tags: ['Tequila', 'Ginger', 'Popular', 'Jalisco'],
    ),
  ];
}
