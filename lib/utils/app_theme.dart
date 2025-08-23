import 'package:flutter/material.dart';
import 'app_styles.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData getLightTheme() {
    return ThemeData(
      primaryColor: AppColors.whiteColor,
      scaffoldBackgroundColor: AppColors.getBackgroundColor(false),
      tabBarTheme: TabBarThemeData(
        indicatorColor: AppColors.getTextColor(false),
        labelColor: AppColors.getTextColor(false),
        unselectedLabelColor: AppColors.greyColor,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.getAppBarColor(false),
        iconTheme: IconThemeData(color: AppColors.getIconColor(false)),
        titleTextStyle: TextStyle(
          color: AppColors.getTextColor(false),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      textTheme: TextTheme(
        labelLarge: AppStyles.bold16Black,
        labelSmall: AppStyles.medium12Gray,
        labelMedium: AppStyles.medium14Black,
        headlineMedium: AppStyles.medium24Black,
        headlineLarge: AppStyles.medium20Black,
      ),
      cardTheme: CardThemeData(
        color: AppColors.getCardColor(false),
        elevation: 2,
      ),
      dividerTheme: DividerThemeData(color: AppColors.getDividerColor(false)),
    );
  }

  static ThemeData getDarkTheme() {
    return ThemeData(
      primaryColor: AppColors.blackColor,
      scaffoldBackgroundColor: AppColors.getBackgroundColor(true),
      tabBarTheme: TabBarThemeData(
        indicatorColor: AppColors.getTextColor(true),
        labelColor: AppColors.getTextColor(true),
        unselectedLabelColor: AppColors.greyColor,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.getAppBarColor(true),
        iconTheme: IconThemeData(color: AppColors.getIconColor(true)),
        titleTextStyle: TextStyle(
          color: AppColors.getTextColor(true),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      textTheme: TextTheme(
        labelLarge: AppStyles.bold16White,
        labelSmall: AppStyles.medium12Gray,
        labelMedium: AppStyles.medium14White,
        headlineMedium: AppStyles.medium24White,
        headlineLarge: AppStyles.medium20White,
      ),
      cardTheme: CardThemeData(
        color: AppColors.getCardColor(true),
        elevation: 2,
      ),
      dividerTheme: DividerThemeData(color: AppColors.getDividerColor(true)),
    );
  }
}
