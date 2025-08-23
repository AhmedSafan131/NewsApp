import 'package:flutter/material.dart';

class AppColors {
  // Static colors
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color blackColor = Color(0xFF171717);
  static const Color greyColor = Color(0xFFA0A0A0);
  static const Color transparentColor = Colors.transparent;

  // Theme-aware colors
  static Color getBackgroundColor(bool isDarkMode) {
    return isDarkMode ? blackColor : whiteColor;
  }

  static Color getSurfaceColor(bool isDarkMode) {
    return isDarkMode ? blackColor : whiteColor;
  }

  static Color getTextColor(bool isDarkMode) {
    return isDarkMode ? whiteColor : blackColor;
  }

  static Color getIconColor(bool isDarkMode) {
    return isDarkMode ? whiteColor : blackColor;
  }

  static Color getAppBarColor(bool isDarkMode) {
    return isDarkMode ? blackColor : whiteColor;
  }

  static Color getCardColor(bool isDarkMode) {
    return isDarkMode ? const Color(0xFF2A2A2A) : const Color(0xFFF5F5F5);
  }

  static Color getDividerColor(bool isDarkMode) {
    return isDarkMode ? const Color(0xFF404040) : const Color(0xFFE0E0E0);
  }
}
