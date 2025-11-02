import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xxiapp/app/routes/app_pages.dart';

class LoginController extends GetxController {
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final obscureText = true.obs; // .obs untuk reaktif

  void togglePasswordVisibility() {
    obscureText.value = !obscureText.value;
  }

  void login() {
    // --- Untuk DEMO, kita langsung navigasi ---
    Get.offAllNamed(Routes.THEATER);
  }

  void goToSignUp() {
    Get.toNamed(Routes.SIGNUP);
  }

  @override
  void onClose() {
    emailC.dispose();
    passC.dispose();
    super.onClose();
  }
}
