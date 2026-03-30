import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/material_app.dart';
import 'package:home_decore_app/view/onboarding_screen.dart';

void main() {
  // runApp(OnboardingScreen());
  runApp(HomeDecoreApp());
}

class HomeDecoreApp extends StatelessWidget {
  const HomeDecoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: Size(393, 852),
      child: Matrialapp(),
    );
  }
}
