import 'package:flutter/material.dart';
import 'package:galaxy/bottom/bottom_controller.dart';
import 'package:galaxy/constants/AppColors.dart';
import 'package:galaxy/explore/explore_view.dart';
import 'package:galaxy/favourites/favourites_view.dart';
import 'package:galaxy/home/view/home_view.dart';
import 'package:galaxy/profile/profile_view.dart';
import 'package:get/get.dart';

class Bottom extends StatelessWidget {
  const Bottom({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<BottomController>();

    final List<Widget> b = [
      const HomeView(),
      const ExploreView(),
      const FavouritesView(),
      const ProfileView(),
    ];
    return Scaffold(
      body: Obx(() {
        return IndexedStack(index: c.current.value, children: b);
      }),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: c.current.value,
          surfaceTintColor: AppColors.glassBackground,
          indicatorColor: AppColors.primary,
          onDestinationSelected: c.change,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: "Home",
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: "Explore",
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_outline),
              selectedIcon: Icon(Icons.favorite),
              label: "Favourites",
            ),
            NavigationDestination(
              icon: Icon(Icons.account_circle_outlined),
              selectedIcon: Icon(Icons.account_circle),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
