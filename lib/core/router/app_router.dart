import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:math_pet/presentation/pages/splash/splash_page.dart';
import 'package:math_pet/presentation/pages/home/home_page.dart';
import 'package:math_pet/presentation/pages/game/game_page.dart';
import 'package:math_pet/presentation/pages/pet/pet_page.dart';
import 'package:math_pet/presentation/pages/inventory/inventory_page.dart';
import 'package:math_pet/presentation/pages/parent/parent_page.dart';
import 'package:math_pet/presentation/pages/welcome/welcome_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/game',
        builder: (context, state) => const GamePage(),
      ),
      GoRoute(
        path: '/pet',
        builder: (context, state) => const PetPage(),
      ),
      GoRoute(
        path: '/inventory',
        builder: (context, state) => const InventoryPage(),
      ),
      GoRoute(
        path: '/parent',
        builder: (context, state) => const ParentPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('页面不存在: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('返回首页'),
            ),
          ],
        ),
      ),
    ),
  );
}
