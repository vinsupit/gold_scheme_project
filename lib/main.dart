import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/splash_screen/splash_screen_page.dart';

void main() {
  runApp(const GoldSchemeApp());
}

class GoldSchemeApp extends StatelessWidget {
  const GoldSchemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}



