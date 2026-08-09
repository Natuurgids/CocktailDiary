import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class IngredientCategory {
  const IngredientCategory({
    required this.categoryName,
    required this.ingredients,
  });

  final String categoryName;

  final List<String> ingredients;
}
