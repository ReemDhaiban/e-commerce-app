import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:e_commerce/data/repositories/authentication/authentication_repository.dart';
import 'package:e_commerce/data/repositories/user/user_repository.dart';
import 'package:e_commerce/features/authentication/screens/signup/verify_email.dart';
import 'package:e_commerce/features/personalization/models/user_model.dart';
import 'package:e_commerce/utils/constants/image_strings.dart';
import 'package:e_commerce/utils/helpers/network_manager.dart';
import 'package:e_commerce/utils/popups/full_screen_loader.dart';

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
    // 1. Check the form
    if (!signupFormKey.currentState!.validate()) return;

    // 2. Check the privacy checkbox
    if (!privacyPolicy.value) {
      Get.snackbar('Accept Privacy Policy',
          'Please agree to the Privacy Policy and Terms of Use.');
      return;
    }

    // 3. Check the internet
    final isConnected = await TNetworkManager.isConnected();
    if (!isConnected) {
      Get.snackbar('No Internet', 'Please check your connection and try again.');
      return;
    }

    // 4. Show the loader, then talk to Firebase
    TFullScreenLoader.openLoadingDialog(
        'We are creating your account...', TImages.loaderAnimation);
    try {
      final userCredential =
      await AuthenticationRepository.instance.registerWithEmailAndPassword(
        email.text.trim(),
        password.text.trim(),
      );

      final newUser = UserModel(
        id: userCredential.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        username: username.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      TFullScreenLoader.stopLoading();
      Get.snackbar('Congratulations', 'Your account has been created!');
      Get.to(() => const VerifyEmailScreen());
    } catch (e) {
      TFullScreenLoader.stopLoading();
      Get.snackbar('Oh Snap!', e.toString());
    }
  }
}