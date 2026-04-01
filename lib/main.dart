import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/material_app.dart';
import 'package:home_decore_app/core/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(HomeDecoreApp());
}

class HomeDecoreApp extends StatelessWidget {
  HomeDecoreApp({super.key});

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
