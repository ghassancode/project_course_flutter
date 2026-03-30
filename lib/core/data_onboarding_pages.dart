// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/core/widgets/shaps_arrowForwardIcon.dart';
import 'package:home_decore_app/view/page_view_onboarding.dart';

class DataOnboardingPages {
  static List<Map<String, dynamic>> pageViewComponat = [
    {
      "pathImage": "images/onBoarding1.png",
      "arrowForwardIcon": [
        LineIcon(color: ThemeApp.pinkColorApp),
        CirclerIcon(),
        CirclerIcon(),
        CirclerIcon(),
      ],
      "title": "Confortable Space",
      "textButton": "Next",
    },
    {
      "pathImage": "images/onBoarding2.png",
      "title": "Modern Design",
      "arrowForwardIcon": [
        CirclerIcon(),
        LineIcon(color: ThemeApp.pinkColorApp),
        CirclerIcon(),
        CirclerIcon(),
      ],
      "textButton": "Next",
    },
    {
      "pathImage": "images/onBoarding3.png",
      "title": "Styled Living",
      "arrowForwardIcon": [
        CirclerIcon(),
        CirclerIcon(),
        LineIcon(color: ThemeApp.pinkColorApp),
        CirclerIcon(),
      ],
      "textButton": "Next",
    },
    {
      "pathImage": "images/onBoarding4.png",
      "title": "Relaxing Furniture",
      "arrowForwardIcon": [
        CirclerIcon(),
        CirclerIcon(),
        CirclerIcon(),
        LineIcon(color: ThemeApp.pinkColorApp),
      ],
      "textButton": "Get Started",
    },
  ];
}
