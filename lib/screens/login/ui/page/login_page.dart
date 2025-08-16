import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/login/ui/widget/login_widget.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  @override
  Widget build(BuildContext context) {
    return  const SafeArea(
      child: Scaffold(
        body: LoginWidget(),
      ),
    );
  }
}