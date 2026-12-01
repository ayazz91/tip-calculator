import 'package:flutter/material.dart';
import 'package:pet_project/colorTheme/colors.dart';
import 'package:pet_project/pages/home_page.dart';
import 'package:pet_project/pages/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: surfaceColor,
      ),
      home: const SplashPage(),
      routes: {
        '/home': (context) => const MyHomePage(),
      }
    );
  }
}
