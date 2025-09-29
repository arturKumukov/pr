import 'package:hive/hive.dart';
import 'package:fridge_chef/shared/models/local_ingredient.dart';
import 'package:fridge_chef/core/services/api_service.dart';

class IngredientRepository {
  static const String boxName = 'ingredients_box';
  final ApiService apiService;

  IngredientRepository({required this.apiService});

  Future<Box<LocalIngredient>> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<LocalIngredient>(boxName);
    }
    return Hive.openBox<LocalIngredient>(boxName);
  }

  Future<List<LocalIngredient>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> upsert(LocalIngredient ingredient) async {
    final box = await _openBox();
    await box.put(ingredient.id, ingredient);
  }

  Future<void> remove(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  // Заглушка для синхронизации с API
  Future<void> syncFromApi() async {
    // final resp = await apiService.get<List<dynamic>>('/ingredients');
    // TODO: распарсить и сохранить
  }
}


