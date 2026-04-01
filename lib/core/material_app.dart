import 'package:flutter/material.dart';
import 'package:home_decore_app/core/theme_App.dart';
import 'package:home_decore_app/View/splash_Screen.dart';
import 'package:provider/provider.dart';
import '../providers/onboarding_provider.dart';
import '../providers/app_state_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/furniture_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import 'package:home_decore_app/view/login_screen.dart';
import 'package:home_decore_app/view/bottom_vav_bar.dart';

class Matrialapp extends StatefulWidget {
  Matrialapp({super.key});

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
        ChangeNotifierProvider(create: (_) => FurnitureProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
        ),
        home: SplashScreen(),
        routes: {
          '/login': (context) => LoginView(),
          '/home': (context) => BottomNav(),
        },
      ),
    );
  }
}
