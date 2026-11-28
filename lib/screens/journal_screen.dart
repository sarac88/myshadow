import 'package:flutter/material.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Diario', style: Theme.of(context).textTheme.headlineMedium),
    );
  }
}