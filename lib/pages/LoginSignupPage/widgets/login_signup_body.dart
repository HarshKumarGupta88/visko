import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visko/pages/LoginSignupPage/widgets/login_form.dart';
import 'package:visko/pages/LoginSignupPage/widgets/signup_form.dart';

class LoginSignupBody extends StatelessWidget {
  const LoginSignupBody({super.key});

  @override
  Widget build(BuildContext context) {
    RxBool isLogin = true.obs;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    isLogin.value = true;
                  },
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width / 2.5,
                    child: Center(
                      child: Text(
                        "Login",
                        style: isLogin.value
                            ? TextStyle(
                              color: Colors.black
                            )
                            : TextStyle(
                              color: Colors.grey
                            )
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    isLogin.value = false;
                  },
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width / 2.5,
                    child: Center(
                      child: Text(
                        "SignUp",
                        style: isLogin.value
                            ? TextStyle(
                              color: Colors.grey
                            )
                            : TextStyle(
                              color: Colors.black
                            )
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Obx(
            () => isLogin.value ? const LoginForm() : const SignUpForm(),
          ),
        ],
      ),
    );
  }
}