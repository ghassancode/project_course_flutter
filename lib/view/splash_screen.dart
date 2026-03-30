import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_App.dart';
import 'package:home_decore_app/view/login_screen.dart';
import 'package:home_decore_app/view/onboarding_screen.dart';
import 'package:home_decore_app/view/bottom_vav_bar.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      final provider = Provider.of<AppStateProvider>(context, listen: false);
      Widget nextRoute;
      if (provider.isLoggedIn) {
        nextRoute = const BottomNav();
      } else if (provider.hasSeenOnboarding) {
        nextRoute = const LoginView();
      } else {
        nextRoute = OnboardingScreen();
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => nextRoute),
      );
    });

    return Scaffold(
      backgroundColor: ThemeApp.pinkColorApp,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: double.infinity),
          Image.asset(
            "images/splash_image.png",
            fit: BoxFit.fill,
            height: 147.h,
            width: 175.w,
          ),
          Text(
            "HOME",
            style: TextStyle(
              color: Colors.white,
              fontSize: 58.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "D E C O R",
            style: TextStyle(
              color: Colors.white,
              fontSize: 33.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
