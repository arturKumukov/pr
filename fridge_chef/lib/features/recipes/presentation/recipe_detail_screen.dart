import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:fridge_chef/shared/models/cached_recipe.dart';

class RecipeDetailScreen extends StatelessWidget {
  final String recipeId;
  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recipe #$recipeId')),
      body: FutureBuilder<CachedRecipe?>(
        future: _load(recipeId),
        builder: (context, snapshot) {
          final data = snapshot.data;
          return CustomScrollView(
            slivers: [
              if (data?.imageUrl != null)
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 220,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Hero(
                      tag: 'recipe_${data?.id ?? recipeId}',
                      child: Image.network(data!.imageUrl!, fit: BoxFit.cover),
                    ),
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data?.title ?? 'Recipe', style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 12),
                      Text(data?.description ?? 'Описание скоро будет'),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<CachedRecipe?> _load(String id) async {
    if (Hive.isBoxOpen('recipes_box')) {
      final box = Hive.box<CachedRecipe>('recipes_box');
      return box.get(id);
    }
    final box = await Hive.openBox<CachedRecipe>('recipes_box');
    return box.get(id);
  }
}


