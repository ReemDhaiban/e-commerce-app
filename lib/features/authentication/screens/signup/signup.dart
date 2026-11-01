import 'package:e_commerce/common/widgets_login_signup/form_divider.dart';
import 'package:e_commerce/common/widgets_login_signup/socials_buttons.dart';
import 'package:e_commerce/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:e_commerce/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///title
              Text(
                TTexts.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: TSizes.spaceBtwSections),

              ///form
              TSignupForm(dark: dark),
              SizedBox(height: TSizes.spaceBtwInputFields),

              ///divider
              TFormDivider(dividerText: TTexts.orSignUpWith, dark: dark),
              const SizedBox(height: TSizes.spaceBtwSections,),
              ///social buttons
              const TSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}

