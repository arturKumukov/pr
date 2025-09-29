import 'package:flutter/foundation.dart';
import 'package:fridge_chef/features/ingredients/data/ingredient_repository.dart';
import 'package:fridge_chef/shared/models/local_ingredient.dart';

class IngredientsProvider extends ChangeNotifier {
  final IngredientRepository repository;
  IngredientsProvider({required this.repository});

  bool _loading = false;
  List<LocalIngredient> _items = <LocalIngredient>[];

  bool get isLoading => _loading;
  List<LocalIngredient> get items => List.unmodifiable(_items);

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _items = await repository.getAll();
    _loading = false;
    notifyListeners();
  }

  Future<void> addIngredient({
    required String id,
    required String name,
    required String category,
    required double quantity,
    required String unit,
  }) async {
    final ing = LocalIngredient()
      ..id = id
      ..name = name
      ..category = category
      ..quantity = quantity
      ..unit = unit
      ..addedAt = DateTime.now();
    await repository.upsert(ing);
    await load();
  }

  Future<void> removeIngredient(String id) async {
    await repository.remove(id);
    await load();
  }
}


