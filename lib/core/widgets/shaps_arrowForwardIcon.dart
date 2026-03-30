import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';

class CirclerIcon extends StatelessWidget {
  const CirclerIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12.w,
      height: 7.h,

      decoration: BoxDecoration(
        color: ThemeApp.yellowColorApp,
        borderRadius: BorderRadius.all(Radius.circular(22.r)),
      ),
    );
  }
}

class LineIcon extends StatelessWidget {
  LineIcon({super.key, required this.color});
  Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.w,
      height: 7.h,

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.all(Radius.circular(22.r)),
      ),
    );
  }
}
