import 'package:cocktails/models/cocktail_ingredient.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class Cocktail {
  const Cocktail({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.glass,
    required this.ingredients,
    required this.instructions,
    required this.garnish,
    this.isPopular = false,
    this.tags = const [],
  });

  factory Cocktail.fromJson(Map<String, dynamic> json) {
    return Cocktail(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      glass: json['glass'] as String,
      ingredients: (json['ingredients'] as List<dynamic>)
          .map((e) => CocktailIngredient.fromJson(e as Map<String, dynamic>))
          .toList(),
      instructions: json['instructions'] as String,
      garnish: json['garnish'] as String,
      isPopular: json['isPopular'] as bool? ?? false,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
    );
  }

  final String id;

  final String name;

  final String imageUrl;

  final String category;

  final String glass;

  final List<CocktailIngredient> ingredients;

  final String instructions;

  final String garnish;

  final bool isPopular;

  final List<String> tags;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'category': category,
      'glass': glass,
      'ingredients': ingredients.map((e) => e.toJson()).toList(),
      'instructions': instructions,
      'garnish': garnish,
      'isPopular': isPopular,
      'tags': tags,
    };
  }
}
