import 'package:flutter/material.dart';
import 'package:my_shadow/widgets/app_shell.dart';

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
      theme: AppTheme.dark, 
      home: const AppShell(),
    );
  }
}