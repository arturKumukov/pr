import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:get_it/get_it.dart';
import 'package:fridge_chef/features/ingredients/presentation/ingredients_provider.dart';
import 'package:fridge_chef/features/recipes/presentation/recipes_provider.dart';
import 'package:fridge_chef/features/ingredients/data/ingredient_repository.dart';
import 'package:fridge_chef/features/recipes/data/recipe_repository.dart';
import 'package:fridge_chef/core/services/api_service.dart';
import 'package:fridge_chef/core/providers/auth_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ThemeModeNotifier extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;

  void setMode(ThemeMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    notifyListeners();
  }
}

List<SingleChildWidget> buildGlobalProviders() {
  return <SingleChildWidget>[
    ChangeNotifierProvider<ThemeModeNotifier>(create: (_) => ThemeModeNotifier()),
    ChangeNotifierProvider<AuthProvider>(
      create: (_) => AuthProvider(FirebaseAuth.instance),
    ),
    ChangeNotifierProvider<IngredientsProvider>(
      create: (_) => IngredientsProvider(
        repository: IngredientRepository(apiService: GetIt.instance<ApiService>()),
      )..load(),
    ),
    ChangeNotifierProvider<RecipesProvider>(
      create: (_) => RecipesProvider(
        repository: RecipeRepository(apiService: GetIt.instance<ApiService>()),
      )..load(),
    ),
  ];
}


