import 'package:flutter/material.dart';
import 'package:news/app_theme.dart';
import 'package:news/home_screen.dart';

import 'news_ditels.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
debugShowCheckedModeBanner: false,
      theme: AppTheme.themeLight,
      themeMode:ThemeMode.light,
      routes: {
        HomeScreen.routeName: (_) => const HomeScreen(),
        NewsDitels.routeName: (_) => const NewsDitels(),
        }
    );
  }
}
