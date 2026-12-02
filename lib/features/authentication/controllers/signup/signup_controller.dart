import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:e_commerce/data/repositories/authentication/authentication_repository.dart';
import 'package:e_commerce/features/authentication/screens/signup/verify_email.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  // One notebook for each text field
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final email = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();
  final signupFormKey = GlobalKey<FormState>();
  final hidePassword = true.obs;
  final privacyPolicy = false.obs;

  /// Runs when the user taps "Create Account"
  Future<void> signup() async {
    try {
      if (!signupFormKey.currentState!.validate()) return;

      if (!privacyPolicy.value) {
        Get.snackbar('Accept Privacy Policy',
            'Please agree to the Privacy Policy and Terms of Use.');
        return;
      }
      await AuthenticationRepository.instance.registerWithEmailAndPassword(
        email.text.trim(),
        password.text.trim(),
      );
      Get.snackbar('Congratulations', 'Your account has been created!');
      Get.to(() => const VerifyEmailScreen());
    } catch (e) {
      Get.snackbar('Oh Snap!', e.toString());
    }
  }
}