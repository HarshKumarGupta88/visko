import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visko/controller/auth_controller.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();
    AuthController authController = Get.put(AuthController());
    return Column(
      children: [
        TextField(
          controller: email,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            
            hintText: "Email",
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        TextField(
          controller: password,
          decoration: InputDecoration(
           
            hintText: "Password",
          ),
        ),
        const SizedBox(
          height: 30,
        ),
        Obx(
          () => authController.isLoading.value
              ? const CircularProgressIndicator()
              : ElevatedButton(onPressed: () async {
                    await authController.login(email.text, password.text);
                  },
                  
                   child: Text(
                      "Login",
                      textAlign: TextAlign.center,
                    ),)
              
              
        ),
      ],
    );
  }
}
