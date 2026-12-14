import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_shadow/services/preferences.dart';

import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_scope.dart';

Future<void> main() async {
	WidgetsFlutterBinding.ensureInitialized();

	// Las dos cosas que tienen que estar listas antes del primer frame:
	// el tema que eligió la usuaria y la conexión con Firebase.
	await Preferences.instance.init();

	await Firebase.initializeApp(
		options: DefaultFirebaseOptions.currentPlatform,
	);

	runApp(MyShadowApp(initialMode: Preferences.instance.themeMode));
}

class MyShadowApp extends StatefulWidget {
	const MyShadowApp({super.key, required this.initialMode});

	/// El tema que había guardado al arrancar.
	final ThemeMode initialMode;

	@override
	State<MyShadowApp> createState() => _MyShadowAppState();
}

class _MyShadowAppState extends State<MyShadowApp> {

  late ThemeMode _mode = widget.initialMode;

  void _setMode(ThemeMode mode) {
    setState(() => _mode = mode);
    Preferences.instance.themeMode = mode;  // la caché se actualiza al momento
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      mode: _mode,
      onModeChanged: _setMode,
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