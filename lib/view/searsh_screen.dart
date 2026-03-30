import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';

class SearshScreen extends StatelessWidget {
  const SearshScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Search",
          style: TextStyle(
            fontSize: 20.sp,
            color: ThemeApp.brownColorApp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 26.w, right: 24.w),
        child: Column(
          children: [
            SizedBox(
              height: 34.h,
              width: 342.w,
              child: TextFormField(
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.filter_list_rounded,
                      color: ThemeApp.pinkColorApp,
                    ),
                  ),
                  hintText: "Search",
                  hintStyle: TextStyle(fontSize: 13.sp),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ThemeApp.brownColorApp),
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ThemeApp.brownColorApp),
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
