import 'package:e_commerce/common/widgets/success_screen/success_screen.dart';
import 'package:e_commerce/features/shop/screens/checkout/widget/billing_address_section.dart';
import 'package:e_commerce/features/shop/screens/checkout/widget/billing_amount_section.dart';
import 'package:e_commerce/features/shop/screens/checkout/widget/billing_payment_section.dart';
import 'package:e_commerce/navigation_menu.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../common/widgets/products/cart/coupon_widget.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../cart/widgets/cart_items.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key, this.showAddRemoveButton = true});

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme
              .of(context)
              .textTheme
              .headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [

              /// -- Items in Cart
              const TCartItems(showAddRemoveButton: false,),
              const SizedBox(height: TSizes.spaceBtwSections),

              /// -- Coupon TextField
              TCouponCode(),

              /// -- Space after Coupon
              const SizedBox(height: TSizes.spaceBtwSections),

              TRoundedContainer(
                showBorder: true,
                padding: const EdgeInsets.all(TSizes.md),
                backgroundColor: dark ? TColors.black : TColors.white,
                child: Column(
                  children: [
                    //pricing
                    TBillingAmountSection(),
                    const SizedBox(height: TSizes.spaceBtwItems),

                    const Divider(),
                    const SizedBox(height: TSizes.spaceBtwItems),

                    TBillingPaymentSection(),
                    const SizedBox(height: TSizes.spaceBtwItems),

                    TBillingAddressSection(),
                    const SizedBox(height: TSizes.spaceBtwItems),

                  ],
                ),
              )
              
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(onPressed: () => Get.to(()=> SuccessScreen(image: TImages.staticSuccessIlustration  , title: "Pyment Success!", subTitle: "Your item will be shipped soon!", onPressed: ()=> Get.offAll(()=> const NavigationMenu()))), child: Text('Checkout \$256.0')),
      ),
    );
  }
}

