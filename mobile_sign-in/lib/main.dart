import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_sign_in/components/atoms/colors.dart';
import 'package:mobile_sign_in/pages/authenticate/authenticate_view.dart';
import 'package:mobile_sign_in/pages/main/main_view.dart';
import 'package:mobile_sign_in/pages/register/register_view.dart';
import 'package:mobile_sign_in/pages/settings/settings_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: SignInColors.blue),
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 20),
          bodyMedium: TextStyle(fontSize: 16),
          bodySmall: TextStyle(fontSize: 12),
          headlineSmall: TextStyle(fontSize: 24),
          headlineMedium: TextStyle(fontSize: 32),
          headlineLarge: TextStyle(fontSize: 48),
          titleLarge: TextStyle(fontSize: 48),
          titleMedium: TextStyle(fontSize: 32),
          titleSmall: TextStyle(fontSize: 24),
          displayLarge: TextStyle(fontSize: 48),
          displayMedium: TextStyle(fontSize: 32),
          displaySmall: TextStyle(fontSize: 24),
        )
      ),
      home: const MainView(),
      routes: {
        RegisterView.route: (context) => const RegisterView(),
        AuthenticateView.route: (context) => const AuthenticateView(),
        SettingsView.route: (context) => const SettingsView(),
      },
    );
  }
}
