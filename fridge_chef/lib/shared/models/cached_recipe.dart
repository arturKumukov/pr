import 'package:hive/hive.dart';

part 'cached_recipe.g.dart';

@HiveType(typeId: 1)
class CachedRecipe extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String description;

  @HiveField(3)
  late List<String> ingredients;

  @HiveField(4)
  late List<String> instructions;

  @HiveField(5)
  late int prepTime;

  @HiveField(6)
  late int cookTime;

  @HiveField(7)
  String? imageUrl;

  @HiveField(8)
  bool isFavorite = false;

  @HiveField(9)
  bool isPremium = false;
}


