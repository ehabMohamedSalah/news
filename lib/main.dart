import 'package:flutter/material.dart';
import 'package:news/utils/app_routes.dart';
import 'package:news/utils/app_theme.dart';

import 'home/category/category_details.dart';
import 'home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        AppRoutes.homeRoute: (context) => const HomeScreen(),

      },
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: HomeScreen(),
    );
  }
}

