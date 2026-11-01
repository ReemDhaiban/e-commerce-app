import 'package:e_commerce/features/shop/screens/home/home.dart';
import 'package:e_commerce/features/shop/screens/store/store.dart';
import 'package:e_commerce/features/shop/screens/wishlist/wishlist.dart';
import 'package:e_commerce/utils/constants/colors.dart';
import 'package:e_commerce/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'features/personalization/screens/settings/settings.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = THelperFunctions.isDarkMode(context);

    return Scaffold(
      body: Obx(() =>controller.screens[controller.selectedIndex.value]),
      bottomNavigationBar: Obx(
       ()=> NavigationBar(
          height: 80,
            elevation: 0,
            selectedIndex: controller.selectedIndex.value,
            backgroundColor: darkMode? TColors.black : Colors.white,
            indicatorColor: darkMode ? TColors.white.withOpacity(0.1): Colors.black.withOpacity(0.2),
            onDestinationSelected: (index) => controller.selectedIndex.value=index ,
            destinations: [NavigationDestination(icon:Icon(Iconsax.home), label: 'Home'),
              NavigationDestination(icon:Icon(Iconsax.shop), label: 'Store'),
              NavigationDestination(icon:Icon(Iconsax.heart), label: 'Wishlist'),
              NavigationDestination(icon:Icon(Iconsax.user), label: 'Profile')]),
      ),
    );
  }
}
class NavigationController extends GetxController{
  final Rx<int> selectedIndex = 0.obs;
  final screens =[const HomeScreen(),const Store(),const FavouriteScreen(),const SettingScreen()];
}