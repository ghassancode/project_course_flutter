import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/model/furniture_model.dart';
import 'package:home_decore_app/providers/cart_provider.dart';
import 'package:home_decore_app/providers/favorite_provider.dart';
import 'package:provider/provider.dart';

class FurnitureDetailsScreen extends StatelessWidget {
  final FurnitureModel furniture;

  FurnitureDetailsScreen({super.key, required this.furniture});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final isFav = favoriteProvider.isFavorite(furniture.id);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Product Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 450.h,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("images/Rectangle 22.png"), 
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Header Buttons
          Positioned(
            top: 50.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.9),
                  child: IconButton(
                    icon: Icon(Icons.arrow_back, color: ThemeApp.brownColorApp),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.9),
                  child: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: ThemeApp.pinkColorApp,
                    ),
                    onPressed: () {
                      favoriteProvider.toggleFavorite(furniture);
                    },
                  ),
                ),
              ],
            ),
          ),

          // Details Content
          Positioned(
            top: 400.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 40.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: Offset(0, -10),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            furniture.name,
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              color: ThemeApp.brownColorApp,
                            ),
                          ),
                        ),
                        Text(
                          "\$${furniture.price}",
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: ThemeApp.pinkColorApp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20.sp),
                        SizedBox(width: 5.w),
                        Text(
                          "4.5",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                        ),
                        SizedBox(width: 5.w),
                        Text(
                          "(128 reviews)",
                          style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: Color(0xFFFBECE8),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            furniture.category,
                            style: TextStyle(color: ThemeApp.pinkColorApp, fontSize: 12.sp, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: ThemeApp.brownColorApp,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      furniture.description,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[600],
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 100.h), // Space for button
                  ],
                ),
              ),
            ),
          ),

          // Bottom Action Button
          Positioned(
            bottom: 30.h,
            left: 30.w,
            right: 30.w,
            child: SizedBox(
              height: 55.h,
              child: ElevatedButton(
                onPressed: () {
                  cartProvider.addToCart(furniture);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${furniture.name} added to cart"),
                      backgroundColor: ThemeApp.pinkColorApp,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ThemeApp.pinkColorApp,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Add To Cart",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
