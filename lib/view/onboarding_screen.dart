import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../providers/onboarding_provider.dart';

import '../providers/app_state_provider.dart';

import '../view/login_screen.dart';

import 'bottom_vav_bar.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: "Confortable Space",

      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",

      image: "Images/onBoarding1.png",
    ),

    OnboardingData(
      title: "Modern Design",

      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",

      image: "Images/onBoarding2.png",
    ),

    OnboardingData(
      title: "Styled Living",

      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",

      image: "Images/onBoarding3.png",
    ),

    OnboardingData(
      title: "Relaxing Furniture",

      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",

      image: "Images/onBoarding4.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: Colors.white,

          body: Stack(
            children: [
              PageView.builder(
                controller: _controller,

                itemCount: _pages.length,

                onPageChanged: (index) {
                  provider.jumpToPage(index);
                },

                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),

              Positioned(
                top: 50,

                right: 20,

                child: TextButton(
                  onPressed: () => provider.jumpToPage(_pages.length - 1),

                  child: const Text(
                    "Skip ➔",

                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

              Positioned(
                bottom: 40,

                left: 20,

                right: 20,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: List.generate(
                        _pages.length,

                        (index) => _buildDot(provider.currentIndex, index),
                      ),
                    ),

                    ElevatedButton(
                      onPressed: () {
                        if (provider.isLastPage) {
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
                        } else {
                          provider.nextPage();

                          _controller.nextPage(
                            duration: const Duration(milliseconds: 300),

                            curve: Curves.easeInOut,
                          );
                        }
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF5B7A8),

                        foregroundColor: Colors.white,

                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,

                          vertical: 15,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),

                        elevation: 0,
                      ),

                      child: Text(provider.isLastPage ? "Get Started" : "Next"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

Widget _buildPage(OnboardingData page) {
    // اللون الزهري الفاتح جداً للخلفية والإطار
    const Color lightPinkAccent = Color(0xFFFBECE8); 

    return Column(
      children: [
        Expanded(
          flex: 6,
          // حاوية خارجية جديدة بلون زهري فاتح (الإطار السفلي)
          child: Container(
            color: lightPinkAccent, 
            child: Column(
              children: [
                Expanded(
                  // الحاوية الأساسية للصورة بلون أبيض
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      // الحفاظ على انحناء الزاوية السفلية اليسرى للأبيض
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30), 
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                      ),
                      child: Image.asset(
                        page.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // هذه الحاوية الفارغة الفارغة تحت الأبيض تخلق الإطار الزهري
                const SizedBox(height: 25), // ارتفاع الإطار السفلي
              ],
            ),
          ),
        ),
        // هذا الجزء للنص ولا يتغير
        Expanded(
          flex: 4,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  page.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF5B7A8),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  page.description,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[500],
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildDot(int currentIndex, int index) {
    return Container(
      height: 6,

      width: currentIndex == index ? 24 : 8,

      margin: const EdgeInsets.only(right: 5),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),

        color: currentIndex == index
            ? const Color(0xFFF5B7A8)
            : Colors.grey[300],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }
}

class OnboardingData {
  final String title;

  final String description;

  final String image;

  const OnboardingData({
    required this.title,

    required this.description,

    required this.image,
  });
}
