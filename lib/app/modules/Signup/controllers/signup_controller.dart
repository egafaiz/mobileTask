import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final confirmPassC = TextEditingController();

  final obscurePass = true.obs;
  final obscureConfirmPass = true.obs;

  void togglePassVisibility() {
    obscurePass.value = !obscurePass.value;
  }

  void toggleConfirmPassVisibility() {
    obscureConfirmPass.value = !obscureConfirmPass.value;
  }

  void register() {
    // Logika register di sini
    // ...
    Get.back(); // Kembali ke halaman login
  }

  @override
  void onClose() {
    nameC.dispose();
    emailC.dispose();
    passC.dispose();
    confirmPassC.dispose();
    super.onClose();
  }
}
