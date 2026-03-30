import 'package:flutter/material.dart';
import 'package:home_decore_app/core/data_onboarding_pages.dart';

class OnboardingProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  bool get isFirstPage => _currentIndex == 0;
  bool get isLastPage =>
      _currentIndex == DataOnboardingPages.pageViewComponat.length - 1;

  void nextPage() {
    if (!isLastPage) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (!isFirstPage) {
      _currentIndex--;
      notifyListeners();
    }
  }

  void jumpToPage(int index) {
    if (index >= 0 && index < DataOnboardingPages.pageViewComponat.length) {
      _currentIndex = index;
      notifyListeners();
    }
  }
}
