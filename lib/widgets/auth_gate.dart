import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../screens/login_screen.dart';
import '../services/auth_service.dart';
import 'app_shell.dart';

/// Escucha a Firebase y decide qué pantalla toca.
class AuthGate extends StatelessWidget {
	const AuthGate({super.key});

	@override
	Widget build(BuildContext context) {
		return StreamBuilder<User?>(
		stream: AuthService.instance.authChanges(),
		builder: (context, snapshot) {
			// Aún no sabemos si hay sesión guardada de la vez anterior.
			if (snapshot.connectionState == ConnectionState.waiting) {
			return const Scaffold(
				body: Center(child: CircularProgressIndicator()),
			);
			}

			return snapshot.hasData ? const AppShell() : const LoginScreen();
		},
		);
	}
}