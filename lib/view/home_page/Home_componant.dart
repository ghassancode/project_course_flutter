import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/view/searsh_screen.dart';
import '../../core/theme_app.dart';
import '../../core/widgets/custom_button.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Hi, Welcome Back",
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        CircleAvatar(
          radius: 15.r,
          backgroundColor: ThemeApp.pinkColorApp,
          child: Center(
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SearshScreen();
                    },
                  ),
                );
              },
              icon: Icon(
                Icons.search,
                color: ThemeApp.blackColorApp,
                size: 18.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SpecialOfferBanner extends StatelessWidget {
  const SpecialOfferBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 349.w,
      height: 132.h,

      child: Image.asset(
        "images/home_pae_image.png",
        fit: BoxFit.cover,
        width: 349.w,
        height: 132.h,
      ),
    );
  }
}

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> categoryImages = [
      "images/categorie1.png",
      "images/categorie2.png",
      "images/categorie3.png",
      "images/categorie4.png",
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _CategoryIcon(
          backeGroundColor: ThemeApp.yellowColorApp,
          imagePath: "images/categorie1.png",
        ),
        _CategoryIcon(
          backeGroundColor: ThemeApp.pinkColorApp,
          imagePath: "images/categorie2.png",
        ),
        _CategoryIcon(
          backeGroundColor: ThemeApp.yellowColorApp,
          imagePath: "images/categorie3.png",
        ),
        _CategoryIcon(
          backeGroundColor: ThemeApp.yellowColorApp,
          imagePath: "images/categorie4.png",
        ),
      ],
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  String imagePath;
  Color backeGroundColor;
  _CategoryIcon({required this.imagePath, required this.backeGroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65.w,
      height: 65.h,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: backeGroundColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Image.asset(
        imagePath,
        width: 30.w,
        height: 30.h,
        fit: BoxFit.fill,
      ),
    );
  }
}

class BestSellerCard extends StatelessWidget {
  const BestSellerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 171.h,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            child: Container(
              height: 142.h,
              width: 349.w,
              padding: EdgeInsets.only(left: 15.w),
              decoration: BoxDecoration(
                color: ThemeApp.pinkColorApp,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 22.h),
                      Text(
                        "Kitchen Cart",
                        style: TextStyle(color: ThemeApp.blackColorApp),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        "Lorem ipsum dolor sit amet,\n consectetur adipiscing elit",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(height: 10.h),
                      SizedBox(
                        width: 190.w,
                        child: Row(
                          spacing: 52.w,
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MaterialButton(
                              minWidth: 44.w,
                              height: 17.h,
                              onPressed: () {},
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(53.r),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.star_rate_rounded,
                                    color: ThemeApp.pinkColorApp,
                                  ),
                                  Text("4.5"),
                                ],
                              ),
                            ),
                            MaterialButton(
                              minWidth: 50.w,
                              height: 36.h,
                              onPressed: () {},
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(53.r),
                              ),
                              child: Text(
                                "Shop Now",
                                style: TextStyle(fontSize: 9.sp),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 10,
            child: Expanded(
              child: Image.asset(
                fit: BoxFit.fill,
                "images/Kitchen Cart_image.png",
                width: 171.w,
                height: 171.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String imagePath;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15.r),
            child: Image.asset(imagePath, fit: BoxFit.cover),
          ),
          SizedBox(height: 8.h),
          Text(
            name,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: ThemeApp.brownColorApp,
            ),
          ),
          Text(
            price,
            style: TextStyle(color: ThemeApp.pinkColorApp, fontSize: 12.sp),
          ),
        ],
      ),
    );
  }
}

//  Expanded(
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   minimumSize: Size(44.w, 17.h),
//                                 ),
//                                 onPressed: () {},
//                                 child: 
//                               ),
//                             ), Expanded(
//                               child: MaterialButton(
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.all(
//                                     Radius.circular(52.r),
//                                   ),
//                                 ),
//                                 color: Colors.white,
//                                 onPressed: () {},
//                                 minWidth: 50.w,
//                                 child: Expanded(
//                                   child: 
//                                   ),
//                                 ),
//                                 height: 19.h,
//                               ),
//                             ),
//                             Expanded(
//                               child: MaterialButton(
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.all(
//                                     Radius.circular(52.r),
//                                   ),
//                                 ),
//                                 color: Colors.white,
//                                 onPressed: () {},
//                                 minWidth: 50.w,
//                                 child: Expanded(
//                                   child: Text(
//                                     "Shop Now",
//                                     style: TextStyle(
//                                       fontSize: 9.sp,
//                                       color: ThemeApp.blackColorApp,
//                                     ),
//                                   ),
//                                 ),
//                                 height: 19.h,
//                               ),
//                             ),
//                             // SizedBox(width: 20.w),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),