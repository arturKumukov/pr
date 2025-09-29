import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fridge_chef/features/recipes/presentation/recipes_provider.dart';
import 'package:fridge_chef/shared/widgets/recipe_card.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:fridge_chef/core/providers/auth_provider.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipesProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: TextField(
              onChanged: context.read<RecipesProvider>().setQuery,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Поиск рецептов',
                filled: true,
                border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
            ),
          ),
        ),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.82,
              ),
              itemCount: provider.filteredItems.length,
              itemBuilder: (context, index) {
                final r = provider.filteredItems[index];
                final isLocked = !context.watch<AuthProvider>().isPro && r.isPremium;
                return Hero(
                  tag: 'recipe_${r.id}',
                  child: RecipeCard(
                    title: isLocked ? '${r.title} (PRO)' : r.title,
                    imageUrl: r.imageUrl,
                    onTap: () => isLocked ? context.go('/premium') : context.go('/recipe/${r.id}')
                  ),
                );
              },
            ),
    );
  }
}


