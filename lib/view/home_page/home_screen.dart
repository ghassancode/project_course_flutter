import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/core/widgets/shaps_arrowForwardIcon.dart';
import 'package:home_decore_app/core/widgets/title_home_screen.dart';
import 'package:home_decore_app/view/home_page/Home_componant.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                const HomeHeader(),

                SizedBox(height: 20.h),
                const SpecialOfferBanner(),

                SizedBox(height: 15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LineIcon(color: ThemeApp.blackColorApp),
                    SizedBox(width: 4.w),
                    LineIcon(color: ThemeApp.pinkColorApp),
                    SizedBox(width: 4.w),
                    LineIcon(color: ThemeApp.pinkColorApp),
                  ],
                ),

                SizedBox(height: 25.h),
                TitleHomeScreen(title: "Categories"),
                SizedBox(height: 15.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCategoryItem(
                      icon: Icons.chair_outlined,
                      isSelected: false,
                    ),
                    _buildCategoryItem(
                      icon: Icons.bed_outlined,
                      isSelected: true,
                    ),
                    _buildCategoryItem(
                      icon: Icons.table_restaurant_outlined,
                      isSelected: false,
                    ),
                    _buildCategoryItem(
                      icon: Icons.door_sliding_outlined,
                      isSelected: false,
                    ),
                  ],
                ),

                SizedBox(height: 26.h),
                TitleHomeScreen(title: "Best Seller"),
                SizedBox(height: 12.h),
                const BestSellerCard(),

                SizedBox(height: 24.h),
                TitleHomeScreen(title: "New Collection"),
                SizedBox(height: 12.h),

                Row(
                  children: [
                    Expanded(
                      child: ProductCard(
                        name: "Aluminum Chair",
                        price: "\$120.00",
                        imagePath: "images/Rectangle 22.png",
                        onFavoriteTap: () {},
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: ProductCard(
                        name: "Stylish Chair",
                        price: "\$120.00",
                        imagePath: "images/Rectangle 22 (1).png",
                        onFavoriteTap: () {},
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem({
    required IconData icon,
    required bool isSelected,
  }) {
    return Container(
      width: 62.w,
      height: 62.h,
      decoration: BoxDecoration(
        color: isSelected ? ThemeApp.pinkColorApp : const Color(0xFFFBECE8),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Center(
        child: Icon(
          icon,
          size: 30.sp,
          color: isSelected ? Colors.white : ThemeApp.pinkColorApp,
        ),
      ),
    );
  }
}

Widget ProductCard({
  required String name,
  required String price,
  required String imagePath,
  VoidCallback? onFavoriteTap,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Stack(
        children: [
          Container(
            height: 180.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            bottom: 8.h,
            right: 8.w,
            child: InkWell(
              onTap: onFavoriteTap,
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.favorite,
                  color: ThemeApp.pinkColorApp,
                  size: 18.sp,
                ),
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: 8.h),

      Text(
        name,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            price,
            style: TextStyle(
              fontSize: 14.sp,
              color: ThemeApp.pinkColorApp,
              fontWeight: FontWeight.w600,
            ),
          ),

          Icon(Icons.add_circle, color: ThemeApp.pinkColorApp, size: 22.sp),
        ],
      ),
    ],
  );
}
