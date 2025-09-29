import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fridge_chef/core/di/locator.dart';
import 'package:provider/provider.dart';
import 'package:fridge_chef/core/providers/app_providers.dart';
import 'package:fridge_chef/core/storage/hive_init.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fridge_chef/l10n/l10n.dart';
import 'package:fridge_chef/core/firebase/firebase_init.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveInit.init();
  await FirebaseInit.init();
  await setupLocator();
  runApp(const FridgeChefApp());
}

class FridgeChefApp extends StatelessWidget {
  const FridgeChefApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (context, state) => const _HomeScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: 'pantry',
              builder: (context, state) => const _PlaceholderScreen(title: 'Pantry'),
            ),
            GoRoute(
              path: 'recipes',
              builder: (context, state) => const _PlaceholderScreen(title: 'Recipes'),
            ),
            GoRoute(
              path: 'recipe/:id',
              builder: (context, state) => const _PlaceholderScreen(title: 'Recipe Detail'),
            ),
            GoRoute(
              path: 'cooking',
              builder: (context, state) => const _PlaceholderScreen(title: 'Cooking'),
            ),
            GoRoute(
              path: 'premium',
              builder: (context, state) => const _PlaceholderScreen(title: 'Premium'),
            ),
          ],
        ),
      ],
    );

    return MultiProvider(
      providers: buildGlobalProviders(),
      child: MaterialApp.router(
        title: 'FridgeChef',
        theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8A87C),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        ),
        darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8A87C),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        ),
        themeMode: context.watch<ThemeModeNotifier>().mode,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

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

class _PlaceholderScreen extends StatelessWidget {
  final String title;
  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('$title screen coming soon'),
      ),
    );
  }
}


