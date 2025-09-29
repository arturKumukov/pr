import 'package:hive/hive.dart';
import 'package:fridge_chef/shared/models/cached_recipe.dart';
import 'package:fridge_chef/core/services/api_service.dart';

class RecipeRepository {
  static const String boxName = 'recipes_box';
  final ApiService apiService;

  RecipeRepository({required this.apiService});

  Future<Box<CachedRecipe>> _openBox() async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<CachedRecipe>(boxName);
    }
    return Hive.openBox<CachedRecipe>(boxName);
  }

  Future<List<CachedRecipe>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> upsert(CachedRecipe recipe) async {
    final box = await _openBox();
    await box.put(recipe.id, recipe);
  }

  Future<void> remove(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  // Заглушка для загрузки из API
  Future<List<CachedRecipe>> fetchFromApi() async {
    // final resp = await apiService.get<List<dynamic>>('/recipes');
    // TODO: распарсить
    return <CachedRecipe>[];
  }
}


