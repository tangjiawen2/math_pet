import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_pet/core/theme/app_theme.dart';
import 'package:math_pet/core/router/app_router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MathPetApp(),
    ),
  );
}

class MathPetApp extends StatelessWidget {
  const MathPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: '数学宠物',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
