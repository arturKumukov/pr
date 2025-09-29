import 'package:hive_flutter/hive_flutter.dart';
import 'package:fridge_chef/shared/models/local_ingredient.dart';
import 'package:fridge_chef/shared/models/cached_recipe.dart';

class HiveInit {
  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(LocalIngredientAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(CachedRecipeAdapter());
    }
  }
}


