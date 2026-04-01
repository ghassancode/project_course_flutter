import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/model/furniture_model.dart';
import 'package:home_decore_app/providers/favorite_provider.dart';
import 'package:home_decore_app/view/furniture_details_screen.dart';
import 'package:provider/provider.dart';

class FavoretScreen extends StatelessWidget {
  FavoretScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final favoriteItems = favoriteProvider.favoriteItems;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Wishlist',
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontSize: 25.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: favoriteItems.isEmpty
          ? _buildEmptyState()
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   SizedBox(height: 10.h),
                   Text(
                    "My Board",
                    style: TextStyle(
                      color: ThemeApp.brownColorApp,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Expanded(
                    child: ListView.builder(
                      itemCount: favoriteItems.length,
                      itemBuilder: (context, index) {
                        return FavoriteListItem(
                          furniture: favoriteItems[index],
                          onToggleFav: () {
                            favoriteProvider.toggleFavorite(favoriteItems[index]);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.description_outlined,
                size: 150.sp,
                color: Color(0xFFFBECE8),
              ),
              Positioned(
                bottom: 20.h,
                right: 20.w,
                child: Icon(
                  Icons.favorite,
                  size: 60.sp,
                  color: Color(0xFFFBECE8),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Text(
            'Your Wishlist Is\nEmpty.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: ThemeApp.brownColorApp,
            ),
          ),
        ],
      ),
    );
  }
}

class FavoriteListItem extends StatelessWidget {
  final FurnitureModel furniture;
  final VoidCallback onToggleFav;

  FavoriteListItem({
    super.key,
    required this.furniture,
    required this.onToggleFav,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FurnitureDetailsScreen(furniture: furniture),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 25.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: Image with Heart Overlay
            Stack(
              children: [
                Container(
                  width: 100.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: Color(0xFFFBECE8),
                    image: DecorationImage(
                      image: AssetImage("images/Rectangle 22.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 5.h,
                  right: 5.w,
                  child: GestureDetector(
                    onTap: onToggleFav,
                    child: CircleAvatar(
                      radius: 14.r,
                      backgroundColor: Colors.white.withValues(alpha: 0.8),
                      child: Icon(Icons.favorite, size: 16.sp, color: ThemeApp.pinkColorApp),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 15.w),
            // Right: Content
            Expanded(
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
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: ThemeApp.brownColorApp,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: ThemeApp.pinkColorApp,
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Text(
                          "\$${furniture.price}",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    furniture.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey,
                      height: 1.4,
                    ),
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
