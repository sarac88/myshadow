import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../utils/validators.dart';
import '../widgets/app_shell.dart';
import '../widgets/auth_layout.dart';
import '../widgets/buttons.dart';
import '../widgets/labeled_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _showPassword = false;
  bool _acceptedTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onCreate() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    // Paso 12: aquí se creará la cuenta de verdad.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const AppShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Crea tu cuenta',
      subtitle: 'Empieza tu diario de sueños. Solo te llevará un minuto.',
      children: [
        Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              LabeledField(
                label: 'Nombre',
                hint: 'Cómo quieres que te llamemos',
                controller: _nameController,
                validator: validateName,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 18),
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
                hint: 'Mínimo 8 caracteres',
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
        const SizedBox(height: 20),

        _TermsCheckbox(
          value: _acceptedTerms,
          onChanged: (value) => setState(() => _acceptedTerms = value),
        ),
        const SizedBox(height: 24),

        PrimaryButton(
          label: 'Crear cuenta',
          onTap: _onCreate,
          enabled: _acceptedTerms,
        ),
        const SizedBox(height: 26),

        AuthFooter(
          question: '¿Ya tienes cuenta? ',
          action: 'Inicia sesión',
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

/// La casilla de los términos. Toda la fila es tocable, no solo el cuadrito.
class _TermsCheckbox extends StatelessWidget {
  const _TermsCheckbox({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            height: 22,
            child: Checkbox(
              value: value,
              // Checkbox admite un tercer estado, así que da bool?.
              onChanged: (checked) => onChanged(checked ?? false),
              activeColor: AppColors.lavender,
              checkColor: AppColors.night,
              side: BorderSide(
                color: AppColors.lightMoon.withValues(alpha: 0.35),
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Acepto los términos y la política de privacidad',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 13.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}