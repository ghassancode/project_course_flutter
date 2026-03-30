
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';

class EmptyScreen extends StatelessWidget {
  String title;
  IconData icon;
  String text;
  EmptyScreen({super.key, required this.icon, required this.text, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(),
          Icon(icon, size: 205.sp, color: ThemeApp.yellowColorApp),
          SizedBox(height: 27.h),
          Text(
            text,
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
