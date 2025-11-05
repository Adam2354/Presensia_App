import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // TODO: initialize Firebase here (Firebase.initializeApp(...))
  runApp(const PresensiaApp());
}

class PresensiaApp extends StatelessWidget {
  const PresensiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Presensia',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        // tambah route lain seperti '/login', '/home'
      },
    );
  }
}