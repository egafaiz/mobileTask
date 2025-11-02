import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xxiapp/app/modules/signup/controllers/signup_controller.dart';
import 'package:xxiapp/app/theme/app_colors.dart';
import 'package:xxiapp/app/widgets/custom_text_field.dart';
import 'package:xxiapp/app/widgets/gradient_button.dart';

// Perhatikan: Nama kelas diubah menjadi SignUpView
class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryDark, AppColors.primaryBlue],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                      child: Text("Theater App",
                          style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold))),
                ),
                const SizedBox(height: 32),
                
                const Text(
                  'Sign-up',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  "Let's get started",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                CustomTextField(
                  controller: controller.nameC,
                  hintText: 'Your Full Name',
                  prefixIcon: Icons.person_outline,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: controller.emailC,
                  hintText: 'Email',
                  prefixIcon: Icons.email_outlined,
                ),
                const SizedBox(height: 16),
                Obx(() => CustomTextField(
                      controller: controller.passC,
                      hintText: 'Password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: controller.obscurePass.value,
                      suffixIcon: IconButton(
                        icon: Icon(controller.obscurePass.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined),
                        onPressed: controller.togglePassVisibility,
                      ),
                    )),
                const SizedBox(height: 16),
                Obx(() => CustomTextField(
                      controller: controller.confirmPassC,
                      hintText: 'Confirm Password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: controller.obscureConfirmPass.value,
                      suffixIcon: IconButton(
                        icon: Icon(controller.obscureConfirmPass.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined),
                        onPressed: controller.toggleConfirmPassVisibility,
                      ),
                    )),
                const SizedBox(height: 32),

                GradientButton(
                  text: 'Register',
                  onPressed: controller.register,
                ),
                const SizedBox(height: 32),

                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                      children: [
                        TextSpan(
                          text: 'Login here',
                          style: const TextStyle(
                            color: AppColors.gradientEnd,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Get.back(), 
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
