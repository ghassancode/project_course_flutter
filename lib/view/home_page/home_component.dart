import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/model/furniture_model.dart';
import 'package:home_decore_app/providers/cart_provider.dart';
import 'package:home_decore_app/providers/favorite_provider.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback? onSearchTap;
  HomeHeader({super.key, this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Hi, Welcome Back",
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        GestureDetector(
          onTap: onSearchTap,
          child: CircleAvatar(
            radius: 20.r,
            backgroundColor: Color(0xFFFBECE8),
            child: Icon(
              Icons.search,
              color: ThemeApp.pinkColorApp,
              size: 24.sp,
            ),
          ),
        ),
      ],
    );
  }
}

class SpecialOfferBanner extends StatelessWidget {
  SpecialOfferBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 140.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        image: DecorationImage(
          image: AssetImage("images/home_pae_image.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20.w,
            top: 20.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "SPECIAL\nOFFER",
                  style: TextStyle(
                    color: ThemeApp.brownColorApp,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  "Experience Comfort",
                  style: TextStyle(color: ThemeApp.brownColorApp, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20.w,
            bottom: 20.h,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: ThemeApp.pinkColorApp,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                "20% OFF",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BestSellerCard extends StatelessWidget {
  final FurnitureModel furniture;
  BestSellerCard({super.key, required this.furniture});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 171.h,
      decoration: BoxDecoration(
        color: Color(0xFFFBECE8),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    furniture.name,
                    style: TextStyle(
                      color: ThemeApp.brownColorApp,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    furniture.description,
                    style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 15.h),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 14.sp),
                            SizedBox(width: 4.w),
                            Text("4.5", style: TextStyle(fontSize: 12.sp)),
                          ],
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "Shop Now",
                        style: TextStyle(
                          color: ThemeApp.pinkColorApp,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20.r),
                bottomRight: Radius.circular(20.r),
              ),
              child: Image.asset(
                "images/Kitchen Cart_image.png",
                fit: BoxFit.cover,
                height: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final FurnitureModel furniture;
  final VoidCallback? onTap;

  ProductCard({
    super.key,
    required this.furniture,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final isFav = favoriteProvider.isFavorite(furniture.id);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      image: DecorationImage(
                        image: AssetImage("images/Rectangle 22.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10.h,
                    right: 10.w,
                    child: GestureDetector(
                      onTap: () {
                        favoriteProvider.toggleFavorite(furniture);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isFav ? "Removed from favorites" : "Added to favorites"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: CircleAvatar(
                        radius: 15.r,
                        backgroundColor: Colors.white.withValues(alpha: 0.8),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          size: 18.sp,
                          color: ThemeApp.pinkColorApp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    furniture.name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: ThemeApp.brownColorApp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${furniture.price}",
                        style: TextStyle(
                          color: ThemeApp.pinkColorApp,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          cartProvider.addToCart(furniture);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${furniture.name} added to cart"), duration: Duration(seconds: 1)),
                          );
                        },
                        child: CircleAvatar(
                          radius: 12.r,
                          backgroundColor: ThemeApp.pinkColorApp,
                          child: Icon(Icons.add, color: Colors.white, size: 16.sp),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}