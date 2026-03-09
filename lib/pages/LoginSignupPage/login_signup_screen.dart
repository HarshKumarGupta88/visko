import 'package:flutter/material.dart';
import 'package:visko/pages/LoginSignupPage/widgets/login_signup_body.dart';

class LoginSignupScreen extends StatelessWidget {
  const LoginSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 90,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Auth",
                    ),
                  ],
                ),
                const SizedBox(
                  height: 90,
                ),
                const LoginSignupBody(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}