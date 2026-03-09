import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:visko/pages/HomePage/home_screen.dart';
import 'package:visko/pages/LoginSignupPage/login_signup_screen.dart';

class AuthController extends GetxController {
  final auth = FirebaseAuth.instance;
  RxBool isLoading = false.obs;

  Future<void> createUser(String email, String password) async {
    isLoading.value = true;
    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Get.offAll(HomeScreen());
    } catch (e) {
      print("signup error : $e");
    }
    isLoading.value = false;
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Get.offAll(HomeScreen());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential') {
        Get.snackbar("invali credantial", "invalie email or password");
      }
    } catch (e) {
      print("login error : $e");
    }
    isLoading.value = false;
  }

  Future<void> logoutUser() async {
    isLoading.value = true;
    try {
      await auth.signOut();
      Get.to(LoginSignupScreen());
    } catch (ex) {
      print("logout error : $ex");
    }
    isLoading.value = false;
  }
}
