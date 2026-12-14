import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_shadow/screens/signup_screen.dart';
import 'package:my_shadow/utils/validators.dart';
import 'package:my_shadow/widgets/auth_layout.dart';

import '../services/auth_service.dart';
import '../theme/app_palette.dart';
import '../widgets/buttons.dart';
import '../widgets/labeled_field.dart';

class LoginScreen extends StatefulWidget {
	const LoginScreen({super.key});

	@override
	State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
	/// La llave da acceso al estado del formulario desde fuera del build.
	final _formKey = GlobalKey<FormState>();

	final _emailController = TextEditingController();
	final _passwordController = TextEditingController();

	bool _showPassword = false;
	bool _loading = false;
	String? _error;

	@override
	void dispose() {
		_emailController.dispose();
		_passwordController.dispose();
		super.dispose();
	}

	Future<void> _onLogin() async {
		FocusScope.of(context).unfocus();

		if (!_formKey.currentState!.validate()) return;

		setState(() {
			_loading = true;
			_error = null;
		});

		try {
			await AuthService.instance.signIn(
				email: _emailController.text,
				password: _passwordController.text,
			);
			// Aquí no navegamos. En cuanto Firebase confirme la sesión,
			// el AuthGate cambia de pantalla él solo.
		} on FirebaseAuthException catch (error) {
			if (!mounted) return;
			setState(() => _error = authErrorMessage(error));
		} finally {
			// Si el inicio salió bien, este widget ya no existe: el portero
			// lo ha reemplazado por el armazón. De ahí el mounted.
			if (mounted) setState(() => _loading = false);
		}
	}

	void _onCreateAccount() {
		Navigator.of(context).push(
		MaterialPageRoute(builder: (context) => const SignupScreen()),
		);
	}

	@override
	Widget build(BuildContext context) {
		return AuthLayout(
		title: 'Inicia sesión',
		subtitle:
			'Guarda tus sueños en cualquier dispositivo y descubre tu '
			'perfil onírico.',
		children: [
			Form(
			key: _formKey,
			child: Column(
				children: [
				LabeledField(
					label: 'Correo electrónico',
					hint: 'nombre@correo.com',
					controller: _emailController,
					validator: validateEmail,
					keyboardType: TextInputType.emailAddress,
					textInputAction: TextInputAction.next,
				),
				const SizedBox(height: 18),
				LabeledField(
					label: 'Contraseña',
					hint: 'Tu contraseña',
					controller: _passwordController,
					validator: validatePassword,
					obscureText: !_showPassword,
					textInputAction: TextInputAction.done,
					suffix: PasswordToggle(
					visible: _showPassword,
					onTap: () => setState(() => _showPassword = !_showPassword),
					),
				),
				],
			),
			),
			const SizedBox(height: 14),

			Align(
			alignment: Alignment.centerRight,
			child: LinkText(label: '¿Olvidaste tu contraseña?', onTap: () {}),
			),
			const SizedBox(height: 26),
			if (_error != null) ...[
				AuthError(message: _error!),
				const SizedBox(height: 18),
			],
			PrimaryButton(label: 'Iniciar sesión', onTap: _onLogin, loading: _loading),
			const SizedBox(height: 24),

			const _OrSeparator(),
			const SizedBox(height: 20),

			Row(
			children: [
				Expanded(child: SecondaryButton(label: 'Apple', onTap: () {})),
				const SizedBox(width: 10),
				Expanded(child: SecondaryButton(label: 'Google', onTap: () {})),
			],
			),
			const SizedBox(height: 26),

			AuthFooter(
			question: '¿No tienes cuenta? ',
			action: 'Crear cuenta',
			onTap: _onCreateAccount,
			),
		],
		);
	}
}

/// Dos líneas finas con «o continúa con» en medio.
class _OrSeparator extends StatelessWidget {
	const _OrSeparator();

	@override
	Widget build(BuildContext context) {
		final palette = AppPalette.of(context);

		final line = Expanded(
		child: Container(
			height: 1,
			color: palette.border,
		),
		);

		return Row(
		children: [
			line,
			Padding(
			padding: const EdgeInsets.symmetric(horizontal: 14),
			child: Text(
				'o continúa con',
				style: Theme.of(context).textTheme.bodyMedium?.copyWith(
				fontSize: 12.5,
				color: palette.onSurfaceMuted,
				),
			),
			),
			line,
		],
		);
	}
}