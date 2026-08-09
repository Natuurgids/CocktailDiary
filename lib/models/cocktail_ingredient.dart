import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class CocktailIngredient {
  const CocktailIngredient({required this.name, required this.amount});

  factory CocktailIngredient.fromJson(Map<String, dynamic> json) {
    return CocktailIngredient(
      name: json['name'] as String,
      amount: json['amount'] as String,
    );
  }

  final String name;

  final String amount;

  Map<String, dynamic> toJson() {
    return {'name': name, 'amount': amount};
  }
}
