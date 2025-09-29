import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fridge_chef/app/routes.dart';
import 'package:fridge_chef/app/theme/app_theme.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = buildRouter();
    return MaterialApp.router(
      title: 'FridgeChef',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: router,
    );
  }
}


