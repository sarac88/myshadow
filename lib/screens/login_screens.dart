import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/app_shell.dart';
import '../widgets/buttons.dart';
import '../widgets/labeled_field.dart';
import '../widgets/moon_orb.dart';
import '../widgets/wordmark.dart';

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

	@override
	void dispose() {
		_emailController.dispose();
		_passwordController.dispose();
		super.dispose();
	}

	String? _validateEmail(String? value) {
		final text = value?.trim() ?? '';
		if (text.isEmpty) return 'Escribe tu correo';
		if (!text.contains('@') || !text.contains('.')) {
		return 'Ese correo no parece válido';
		}
		return null;
	}

	String? _validatePassword(String? value) {
		if (value == null || value.isEmpty) return 'Escribe tu contraseña';
		if (value.length < 8) return 'Mínimo 8 caracteres';
		return null;
	}

	void _onLogin() {
		FocusScope.of(context).unfocus();

		// validate() llama a TODOS los validadores y pinta los errores.
		// Devuelve true solo si ninguno ha protestado.
		if (!_formKey.currentState!.validate()) return;

		// Paso 12: aquí irá la llamada real al servidor.
		Navigator.of(context).pushReplacement(
		MaterialPageRoute(builder: (context) => const AppShell()),
		);
	}

	void _onCreateAccount() {
		// Paso 10c: la pantalla de Crear cuenta.
	}

	@override
	Widget build(BuildContext context) {
		final styles = Theme.of(context).textTheme;

		return Scaffold(
		body: Stack(
			children: [
			// El resplandor que entra por arriba.
			Align(
				alignment: const Alignment(0, -1.3),
				child: Container(
				width: 420,
				height: 420,
				decoration: BoxDecoration(
					shape: BoxShape.circle,
					gradient: RadialGradient(
					colors: [
						AppColors.violet.withValues(alpha: 0.35),
						AppColors.violet.withValues(alpha: 0.0),
					],
					),
				),
				),
			),

			SafeArea(
				child: SingleChildScrollView(
				padding: const EdgeInsets.fromLTRB(26, 14, 26, 32),
				child: Form(
					key: _formKey,
					child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						const MoonOrb(size: 54),
						const SizedBox(height: 16),
						const Wordmark(),
						const SizedBox(height: 10),

						Text(
						'Inicia sesión',
						style: styles.displayLarge?.copyWith(fontSize: 34),
						),
						const SizedBox(height: 8),
						Text(
						'Guarda tus sueños en cualquier dispositivo y descubre '
						'tu perfil onírico.',
						style: styles.bodyMedium?.copyWith(fontSize: 14),
						),
						const SizedBox(height: 32),

						LabeledField(
						label: 'Correo electrónico',
						hint: 'nombre@correo.com',
						controller: _emailController,
						validator: _validateEmail,
						keyboardType: TextInputType.emailAddress,
						textInputAction: TextInputAction.next,
						),
						const SizedBox(height: 18),

						LabeledField(
						label: 'Contraseña',
						hint: 'Tu contraseña',
						controller: _passwordController,
						validator: _validatePassword,
						obscureText: !_showPassword,
						textInputAction: TextInputAction.done,
						suffix: IconButton(
							onPressed: () =>
								setState(() => _showPassword = !_showPassword),
							icon: Icon(
							_showPassword
								? Icons.visibility_off_outlined
								: Icons.visibility_outlined,
							size: 20,
							color: AppColors.lightMoon.withValues(alpha: 0.5),
							),
						),
						),
						const SizedBox(height: 14),

						Align(
						alignment: Alignment.centerRight,
						child: _LinkText(
							label: '¿Olvidaste tu contraseña?',
							onTap: () {},
						),
						),
						const SizedBox(height: 26),

						PrimaryButton(label: 'Iniciar sesión', onTap: _onLogin),
						const SizedBox(height: 24),

						const _OrSeparator(),
						const SizedBox(height: 20),

						Row(
						children: [
							Expanded(
							child: SecondaryButton(label: 'Apple', onTap: () {}),
							),
							const SizedBox(width: 10),
							Expanded(
							child: SecondaryButton(label: 'Google', onTap: () {}),
							),
						],
						),
						const SizedBox(height: 26),

						Center(
						child: Row(
							mainAxisSize: MainAxisSize.min,
							children: [
							Text(
								'¿No tienes cuenta? ',
								style: styles.bodyMedium?.copyWith(fontSize: 14),
							),
							_LinkText(
								label: 'Crear cuenta',
								onTap: _onCreateAccount,
							),
							],
						),
						),
					],
					),
				),
				),
			),
			],
		),
		);
	}
}

/// Texto lavanda que se puede tocar.
class _LinkText extends StatelessWidget {
	const _LinkText({required this.label, required this.onTap});

	final String label;
	final VoidCallback onTap;

	@override
	Widget build(BuildContext context) {
		return GestureDetector(
		onTap: onTap,
		child: Text(
			label,
			style: Theme.of(context).textTheme.bodyMedium?.copyWith(
			fontSize: 14,
			fontWeight: FontWeight.w700,
			color: AppColors.lavender,
			),
		),
		);
	}
}

/// Dos líneas finas con «o continúa con» en medio.
class _OrSeparator extends StatelessWidget {
	const _OrSeparator();

	@override
	Widget build(BuildContext context) {
		final line = Expanded(
		child: Container(
			height: 1,
			color: AppColors.lightMoon.withValues(alpha: 0.12),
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
				color: AppColors.lightMoon.withValues(alpha: 0.45),
				),
			),
			),
			line,
		],
		);
	}
}