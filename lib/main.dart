import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'core/app_routes.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const EatSmartApp());
}

class EatSmartApp extends StatelessWidget {
  const EatSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EatSmart',
      theme: AppTheme.lightTheme,
      home: const _AppHome(),
      onGenerateRoute: AppRoutes.generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}

/// App home widget that handles route initialization
class _AppHome extends StatelessWidget {
  const _AppHome();

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}
