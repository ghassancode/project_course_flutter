import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/data_onboarding_pages.dart';
import 'package:home_decore_app/core/widgets/custom_button.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/view/login_screen.dart';
import 'package:home_decore_app/view/bottom_vav_bar.dart';
import '../providers/onboarding_provider.dart';
import '../providers/app_state_provider.dart';

class PageViewOnboarding extends StatelessWidget {
  const PageViewOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingProvider>(
      builder: (context, provider, child) {
        final data = DataOnboardingPages.pageViewComponat;
        return PageView.builder(
          itemCount: data.length,
          onPageChanged: provider.jumpToPage,
          itemBuilder: (context, index) {
            final pageData = data[index];
            return Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      pageData['pathImage'],
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: pageData['arrowForwardIcon'] as List<Widget>,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    pageData['title'],
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: ThemeApp.pinkColorApp,
                    ),
                  ),
                  SizedBox(height: 40.h),
                  CustomButton(
                    text: pageData['textButton'],
                    onPressed: provider.isLastPage
                        ? () {
                            Provider.of<AppStateProvider>(
                              context,
                              listen: false,
                            ).setSeenOnboarding(true);
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginView(),
                              ),
                            );
                          }
                        : provider.nextPage,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
