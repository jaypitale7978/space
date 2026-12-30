import 'package:flutter/cupertino.dart';
import 'package:galaxy/login/login_view.dart';
import 'package:get/get.dart';

import 'onboarding_model.dart';

class OnboardingController extends GetxController {
  final RxInt currentP = 0.obs;
  final PageController p = PageController();

  void pageChanged(int index) {
    currentP.value = index;
  }

  void nextPage() {
    if (currentP.value == onboardingPages.length - 1) {
      Get.off(() => LoginView());
    } else {
      p.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void lastPage() {
    p.jumpToPage(onboardingPages.length - 1);
  }

  @override
  void onClose() {
    p.dispose();
    super.onClose();
  }
}
