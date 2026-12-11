import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_scope.dart';

void main() {
  runApp(const MyShadowApp());
}

class MyShadowApp extends StatefulWidget {
  const MyShadowApp({super.key});

  @override
  State<MyShadowApp> createState() => _MyShadowAppState();
}

class _MyShadowAppState extends State<MyShadowApp> {
  // Paso 11c: esto se leerá de shared_preferences al arrancar.
  ThemeMode _mode = ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      mode: _mode,
      onModeChanged: (mode) => setState(() => _mode = mode),
      child: MaterialApp(
        title: 'MyShadow',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _mode,
        home: const SplashScreen(),
      ),
    );
  }
}