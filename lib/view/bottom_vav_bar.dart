import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/view/cart_page.dart';
import 'package:home_decore_app/view/favoret_screen.dart';
import 'package:home_decore_app/view/home_page/home_screen.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state_provider.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, provider, child) {
        List pages = [HomeScreen(), CartScreen(), FavoretScreen()];

        return Scaffold(
          bottomNavigationBar: NavigationBar(
            backgroundColor: Colors.white,
            indicatorColor: Colors.transparent,
            height: 58.h,
            onDestinationSelected: (value) {
              provider.setBottomNavIndex(value);
            },
            selectedIndex: provider.bottomNavIndex,
            destinations: [
              NavigationDestination(
                icon: Icon(
                  Icons.home_outlined,
                  color: ThemeApp.pinkColorApp,
                  size: 30.sp,
                ),
                label: "Home",
                selectedIcon: Icon(Icons.home_outlined, size: 30.sp),
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.shopping_cart_outlined, size: 30.sp),
                icon: Icon(
                  size: 30.sp,
                  Icons.shopping_cart_outlined,
                  color: ThemeApp.pinkColorApp,
                ),
                label: "Cart",
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.favorite_border_sharp),
                icon: Icon(
                  Icons.favorite_border_sharp,
                  color: ThemeApp.pinkColorApp,
                ),
                label: "Favorite",
              ),
            ],
          ),
          body: pages[provider.bottomNavIndex],
        );
      },
    );
  }
}
