import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fridge_chef/features/home/presentation/home_screen.dart';
import 'package:fridge_chef/features/home/presentation/home_shell.dart';
import 'package:fridge_chef/features/pantry/presentation/pantry_screen.dart';
import 'package:fridge_chef/features/recipes/presentation/recipes_screen.dart';
import 'package:fridge_chef/features/recipes/presentation/recipe_detail_screen.dart';
import 'package:fridge_chef/features/cooking/presentation/cooking_screen.dart';
import 'package:fridge_chef/features/premium/presentation/premium_screen.dart';
import 'package:fridge_chef/features/auth/presentation/login_screen.dart';

GoRouter buildRouter() {
  return GoRouter(
    routes: <RouteBase>[
      ShellRoute(
        builder: (context, state, child) => HomeShell(child: child),
        routes: <RouteBase>[
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/pantry',
            builder: (context, state) => const PantryScreen(),
          ),
          GoRoute(
            path: '/recipes',
            builder: (context, state) => const RecipesScreen(),
          ),
          GoRoute(
            path: '/premium',
            builder: (context, state) => const PremiumScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/recipe/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '0';
          return RecipeDetailScreen(recipeId: id);
        },
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/cooking',
        builder: (context, state) => const CookingScreen(),
      ),
    ],
  );
}


