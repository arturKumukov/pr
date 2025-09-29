import 'package:hive/hive.dart';

part 'local_ingredient.g.dart';

@HiveType(typeId: 0)
class LocalIngredient extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String name;

  @HiveField(2)
  late String category;

  @HiveField(3)
  late double quantity;

  @HiveField(4)
  late String unit;

  @HiveField(5)
  DateTime? expiryDate;

  @HiveField(6)
  late DateTime addedAt;

  @HiveField(7)
  String? imageUrl;
}


