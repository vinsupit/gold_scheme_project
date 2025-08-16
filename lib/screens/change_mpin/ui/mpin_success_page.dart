import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/bottom_navbar/bottom_navbar_page.dart';
import 'package:gold_scheme_project/widgets/appbar.dart';
import 'package:lottie/lottie.dart';

class SuccessMPin extends StatefulWidget {
  const SuccessMPin({super.key});

  @override
  State<SuccessMPin> createState() => _SuccessMPinState();
}

class _SuccessMPinState extends State<SuccessMPin> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_animationController);


    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
    });


    Future.delayed(const Duration(seconds: 6), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavigationBarExample()),
      );
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarDesign(
          onTap: () {},
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/success.json',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: const Text(
                    textAlign: TextAlign.center,
                    'Your MPIN  has been Changed Successfully',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 19,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
