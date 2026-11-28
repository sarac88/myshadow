import 'package:flutter/material.dart';

import 'theme/app_colors.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyShadowApp());
}

class MyShadowApp extends StatelessWidget {
  const MyShadowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShadow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark, // <- aquí entra nuestro tema
      home: const ThemePreviewScreen(),
    );
  }
}

/// Pantalla temporal para comprobar que el tema funciona.
class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Así se lee el tema desde cualquier punto del árbol de widgets.
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MYSHADOW', style: text.labelLarge),
              const SizedBox(height: 40),

              Text('¿Qué soñaste', style: text.displayLarge),
              Text(
                'anoche?',
                style: text.displayLarge?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: AppColors.lavender,
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'Cuéntalo tal como lo recuerdas, aunque no tenga sentido.',
                style: text.bodyMedium,
              ),
              const SizedBox(height: 32),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Esto es una tarjeta', style: text.bodyMedium),
              ),
              const SizedBox(height: 32),

              FilledButton(
                onPressed: () {},
                child: const Text('Analizar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}