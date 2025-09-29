import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FridgeChef')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _NavTile(title: 'Pantry', route: '/pantry'),
          _NavTile(title: 'Recipes', route: '/recipes'),
          _NavTile(title: 'Recipe Detail', route: '/recipe/1'),
          _NavTile(title: 'Cooking', route: '/cooking'),
          _NavTile(title: 'Premium', route: '/premium'),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final String title;
  final String route;
  const _NavTile({required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go(route),
      ),
    );
  }
}


