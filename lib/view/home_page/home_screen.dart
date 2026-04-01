import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/core/widgets/shaps_arrowForwardIcon.dart';
import 'package:home_decore_app/core/widgets/title_home_screen.dart';
import 'package:home_decore_app/view/home_page/home_component.dart';
import 'package:home_decore_app/providers/furniture_provider.dart';
import 'package:home_decore_app/view/furniture_details_screen.dart';
import 'package:home_decore_app/view/search_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final furnitureProvider = Provider.of<FurnitureProvider>(context, listen: false);
      furnitureProvider.fetchAllFurniture();
      furnitureProvider.fetchBestSellingFurniture();
    });
  }

  @override
  Widget build(BuildContext context) {
    final furnitureProvider = Provider.of<FurnitureProvider>(context);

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
                HomeHeader(
                  onSearchTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearchScreen()),
                    );
                  },
                ),
                SizedBox(height: 20.h),
                SpecialOfferBanner(),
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
                _buildCategoriesList(),
                SizedBox(height: 26.h),
                TitleHomeScreen(title: "Best Seller"),
                SizedBox(height: 12.h),
                
                furnitureProvider.isLoading && furnitureProvider.bestSellingFurniture.isEmpty
                    ? Center(child: CircularProgressIndicator())
                    : furnitureProvider.bestSellingFurniture.isEmpty
                        ? Center(child: Text("No best sellers available"))
                        : Container(
                            height: 171.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: furnitureProvider.bestSellingFurniture.length,
                              itemBuilder: (context, index) {
                                final item = furnitureProvider.bestSellingFurniture[index];
                                return Container(
                                  width: 349.w,
                                  margin: EdgeInsets.only(right: 15.w),
                                  child: BestSellerCard(furniture: item),
                                );
                              },
                            ),
                          ),

                SizedBox(height: 24.h),
                TitleHomeScreen(title: "New Collection"),
                SizedBox(height: 12.h),
                
                furnitureProvider.isLoading && furnitureProvider.allFurniture.isEmpty
                    ? Center(child: CircularProgressIndicator())
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 15.w,
                          mainAxisSpacing: 15.h,
                        ),
                        itemCount: furnitureProvider.allFurniture.length,
                        itemBuilder: (context, index) {
                          final furnitureItem = furnitureProvider.allFurniture[index];
                          return ProductCard(
                            furniture: furnitureItem,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => FurnitureDetailsScreen(furniture: furnitureItem),
                                ),
                              );
                            },
                          );
                        },
                      ),
                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesList() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCategoryItem(icon: Icons.chair_outlined, isSelected: false),
        _buildCategoryItem(icon: Icons.bed_outlined, isSelected: true),
        _buildCategoryItem(icon: Icons.table_restaurant_outlined, isSelected: false),
        _buildCategoryItem(icon: Icons.door_sliding_outlined, isSelected: false),
      ],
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
        color: isSelected ? ThemeApp.pinkColorApp : Color(0xFFFBECE8),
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
