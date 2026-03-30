import 'package:flutter/material.dart';
import 'package:home_decore_app/core/theme_App.dart';
import 'package:home_decore_app/View/splash_Screen.dart';
import 'package:provider/provider.dart';
import '../providers/onboarding_provider.dart';
import '../providers/app_state_provider.dart';
import '../providers/auth_provider.dart';

class Matrialapp extends StatefulWidget {
  const Matrialapp({super.key});

  @override
  State<Matrialapp> createState() => _MatrialappState();
}

class _MatrialappState extends State<Matrialapp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
