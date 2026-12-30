import 'package:galaxy/bottom/bottom_controller.dart';
import 'package:galaxy/home/controller/image_of_the_day_controller.dart';
import 'package:galaxy/login/controller/login_controller.dart';
import 'package:galaxy/profile/profile_controller.dart';
import 'package:galaxy/login/controller/login_refresh_controller.dart';
import 'package:galaxy/onboarding/onboarding_controller.dart';
import 'package:galaxy/splash_screen/splash_controller.dart';
import 'package:get/get.dart';

class AllBindings extends Bindings{
  @override
  void dependencies() {
    Get.put(SplashController());
    Get.put(BottomController());
    Get.put(ImageOfTheDayController());
    Get.lazyPut<OnboardingController>(()=>OnboardingController());
    Get.lazyPut<LoginController>(()=> LoginController());
    Get.lazyPut<LoginRefreshController>(()=>LoginRefreshController());
    Get.lazyPut<ProfileController>(()=> ProfileController());

  }
}