import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:provider/provider.dart';
import 'package:home_decore_app/providers/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).tryAutoLogin();
    });
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 25.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Are you sure you want to log out?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: ThemeApp.brownColorApp,
              ),
            ),
            SizedBox(height: 25.h),
            Container(
              height: 1.h,
              width: double.infinity,
              color: Color(0xFFFBECE8),
            ),
            SizedBox(height: 35.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 15.h),
                    decoration: BoxDecoration(
                      color: ThemeApp.pinkColorApp,
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: ThemeApp.brownColorApp,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    Navigator.pop(context);
                    bool success = await authProvider.logout();
                    if (success && mounted) {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        '/login',
                        (route) => false,
                      );
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 15.h),
                    decoration: BoxDecoration(
                      color: Color(0xFFFBECE8),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: Text(
                      "Log Out",
                      style: TextStyle(
                        color: ThemeApp.pinkColorApp,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ThemeApp.brownColorApp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "My Profile",
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15.w),
            child: CircleAvatar(
              radius: 18.r,
              backgroundColor: Color(0xFFFBECE8),
              child: Icon(Icons.mode_edit_outlined, color: ThemeApp.pinkColorApp, size: 20.sp),
            ),
          ),
        ],
      ),
      body: authProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : user == null
              ? Center(child: Text("User not found"))
              : SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.w),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        // Profile Avatar
                        Container(
                          padding: EdgeInsets.all(3.r),
                          child: CircleAvatar(
                            radius: 65.r,
                            backgroundImage: AssetImage("Images/my_photo.jpg"),
                          ),
                        ),
                        SizedBox(height: 15.h),
                        // User Name
                        Text(
                          user.name,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: ThemeApp.brownColorApp,
                          ),
                        ),
                        // ID
                        Text(
                          "ID: 25030024",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 25.h),
                        // Category Section
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          decoration: BoxDecoration(
                            color: Color(0xFFFBECE8),
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildCategoryCard(Icons.person_outline, "Profile"),
                              _buildCategoryCard(Icons.favorite_border, "Wishlist"),
                              _buildCategoryCard(Icons.local_offer_outlined, "My Orders"),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                        // Menu Items list
                        _buildMenuItem(
                          icon: Icons.privacy_tip_outlined,
                          title: "Privacy Policy",
                        ),
                        _buildMenuItem(
                          icon: Icons.credit_card_outlined,
                          title: "Payment Methods",
                        ),
                        _buildMenuItem(
                          icon: Icons.notifications_none_outlined,
                          title: "Notification",
                        ),
                        _buildMenuItem(
                          icon: Icons.settings_outlined,
                          title: "Settings",
                        ),
                        _buildMenuItem(
                          icon: Icons.help_outline,
                          title: "Help",
                        ),
                        _buildMenuItem(
                          icon: Icons.logout,
                          title: "Logout",
                          onTap: () => _showLogoutDialog(context, authProvider),
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildCategoryCard(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 28.sp, color: ThemeApp.pinkColorApp),
        SizedBox(height: 5.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: ThemeApp.brownColorApp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Padding(
        padding: EdgeInsets.only(bottom: 25.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: Color(0xFFFBECE8),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 24.sp,
                color: ThemeApp.pinkColorApp,
              ),
            ),
            SizedBox(width: 15.w),
            Text(
              title,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: ThemeApp.brownColorApp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
