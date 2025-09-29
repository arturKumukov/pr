import 'package:flutter/foundation.dart';
import 'package:fridge_chef/features/recipes/data/recipe_repository.dart';
import 'package:fridge_chef/shared/models/cached_recipe.dart';

class RecipesProvider extends ChangeNotifier {
  final RecipeRepository repository;
  RecipesProvider({required this.repository});

  bool _loading = false;
  List<CachedRecipe> _items = <CachedRecipe>[];
  String _query = '';

  bool get isLoading => _loading;
  List<CachedRecipe> get items => List.unmodifiable(_items);
  String get query => _query;

  List<CachedRecipe> get filteredItems {
    if (_query.isEmpty) return items;
    final q = _query.toLowerCase();
    return _items.where((e) => e.title.toLowerCase().contains(q)).toList();
  }

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _items = await repository.getAll();
    if (_items.isEmpty) {
      // Seed demo data
      final demo = <CachedRecipe>[
        _demo('1', 'Паста с соусом песто', 'https://picsum.photos/seed/pesto/800/450'),
        _demo('2', 'Куриное карри', 'https://picsum.photos/seed/curry/800/450'),
        _demo('3', 'Салат Цезарь', 'https://picsum.photos/seed/caesar/800/450'),
        _demo('4', 'Овсяные панкейки', 'https://picsum.photos/seed/pancakes/800/450'),
      ];
      for (final r in demo) {
        await repository.upsert(r);
      }
      _items = await repository.getAll();
    }
    _loading = false;
    notifyListeners();
  }

  CachedRecipe _demo(String id, String title, String imageUrl) {
    final r = CachedRecipe()
      ..id = id
      ..title = title
      ..description = ''
      ..ingredients = <String>[]
      ..instructions = <String>[]
      ..prepTime = 10
      ..cookTime = 15
      ..imageUrl = imageUrl
      ..isFavorite = false
      ..isPremium = false;
    return r;
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }
}


