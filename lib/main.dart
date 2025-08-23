import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'ui/home/category_page.dart';
import 'ui/home/home_screen.dart';
import 'ui/search/search_screen.dart';
import 'utils/app_routes.dart';
import 'utils/app_theme.dart';
import 'utils/app_theme_provider.dart';
import 'utils/app_language_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppThemeProvider()),
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()),
      ],
      child: Consumer2<AppThemeProvider, AppLanguageProvider>(
        builder: (context, themeProvider, languageProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: AppRoutes.homeRouteName,
            routes: {
              AppRoutes.homeRouteName: (context) => CategoryPage(),
              AppRoutes.categoryRouteName: (context) => const HomeScreen(),
              AppRoutes.searchRouteName: (context) => const SearchScreen(),
            },
            theme: AppTheme.getLightTheme(),
            darkTheme: AppTheme.getDarkTheme(),
            themeMode: themeProvider.themeMode,
            locale: languageProvider.locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}
