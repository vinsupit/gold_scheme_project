import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/select_location/ui/select_location_page.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
        const Duration(seconds: 3),
            () => Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => const LocationPage())));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              height: 200,
              child: Lottie.asset('assets/spring.json'),
            ),
            Center(
              child: Lottie.asset('assets/logo.json'),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              height: 200,
              child: Lottie.asset('assets/triangle.json'),
            ),
          ],
        ),
      ),
    );
  }
}