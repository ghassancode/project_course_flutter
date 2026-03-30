import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';



class TitleHomeScreen extends StatelessWidget {
  String title ;
   TitleHomeScreen({
    super.key,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: ThemeApp.brownColorApp,
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
