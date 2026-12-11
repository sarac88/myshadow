import 'dart:math';

import 'package:flutter/material.dart';
import 'package:my_shadow/screens/login_screen.dart';
import 'package:my_shadow/widgets/wordmark.dart';

import '../theme/app_palette.dart';
import '../widgets/moon_orb.dart';
import '../widgets/progress_bar.dart';

/// La puerta de entrada: marca, lema y una barra que se llena mientras
/// la app arranca. Al terminar, da paso al armazón.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _brandFade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    // La marca aparece durante el primer 40% del tiempo; el resto,
    // se queda quieta mientras la barra sigue llenándose.
    _brandFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
    );

    _controller.forward().then((_) => _goToLogin());
  }

  @override
  void dispose() {
    _brandFade.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _goToLogin() {
    // Han pasado 2,6 segundos: esta pantalla puede haber desaparecido ya.
    // Sin este guardia, usar el context daría error.
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);

    return Scaffold(
      backgroundColor: palette.background,
      body: Stack(
        children: [
          // Resplandor: el halo que envuelve a la luna. Violeta en el tema
          // oscuro, chispa en el claro.
          Align(
            alignment: const Alignment(0, -0.35),
            child: Container(
              width: 460,
              height: 460,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    palette.accentDeep.withValues(alpha: 0.40),
                    palette.accentDeep.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: CustomPaint(painter: _StarPainter(color: palette.stardust)),
          ),

          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  FadeTransition(opacity: _brandFade, child: const _Brand()),
                  const Spacer(flex: 2),
                  _LoadingBar(progress: _controller),
                  const SizedBox(height: 44),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Luna, logotipo y lema.
class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const MoonOrb(size: 104),
        const SizedBox(height: 32),
        const Wordmark(fontSize: 22, letterSpacing: 7),
        const SizedBox(height: 14),
        Text(
          'Escucha lo que tu noche quiere decirte',
          style: styles.bodyMedium?.copyWith(
            fontSize: 13,
            color: palette.onSurface,
          ),
        ),
      ],
    );
  }
}

/// La barra fina del fondo y su texto.
class _LoadingBar extends StatelessWidget {
  const _LoadingBar({required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final palette = AppPalette.of(context);

    return Column(
      children: [
        SizedBox(
          width: 140,
          child: AnimatedBuilder(
            animation: progress,
            builder: (context, child) {
              return ProgressBar(
                value: progress.value,
                height: 3,
                color: palette.accent,
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Preparando tu diario…',
          style: styles.bodyMedium?.copyWith(
            fontSize: 12,
            color: palette.onSurfaceMuted,
          ),
        ),
      ],
    );
  }
}

/// El campo de estrellas del fondo.
class _StarPainter extends CustomPainter {
  const _StarPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Semilla fija: las estrellas salen siempre en el mismo sitio.
    final random = Random(7);
    final paint = Paint();

    for (var i = 0; i < 70; i++) {
      final center = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final radius = 0.6 + random.nextDouble() * 1.2;
      final opacity = 0.15 + random.nextDouble() * 0.5;

      paint.color = color.withValues(alpha: opacity);
      canvas.drawCircle(center, radius, paint);
    }
  }

  // Ahora sí hay algo que puede cambiar: el color al cambiar de tema.
  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) =>
      oldDelegate.color != color;
}