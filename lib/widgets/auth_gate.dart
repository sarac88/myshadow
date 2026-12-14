import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../screens/login_screen.dart';
import '../services/auth_service.dart';
import 'app_shell.dart';

/// Escucha a Firebase y decide qué pantalla toca.
///
/// Es el único sitio de la app que decide eso. Las pantallas de acceso
/// solo piden iniciar o cerrar sesión; quien reacciona es este widget.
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

			// Cuando no hay nadie, el Stream emite null, así que hasData
			// es false. No hace falta comparar con nada.
			return snapshot.hasData ? const AppShell() : const LoginScreen();
		},
		);
	}
}