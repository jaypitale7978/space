import 'package:galaxy/login/controller/login_refresh_controller.dart';
import 'package:galaxy/login/login_view.dart';
import 'package:get/get.dart';

import '../bottom/bottom.dart';

class SplashController extends GetxController {
  final LoginRefreshController c = Get.isRegistered<LoginRefreshController>()
      ? Get.find<LoginRefreshController>()
      : Get.put(LoginRefreshController());
  @override
  void onInit() {
    bootStrap();
    super.onInit();
  }

  Future<void> bootStrap() async {
    final result = await Future.wait([
      Future.delayed((Duration(seconds: 3))),
      c.fetchRefresh(),
    ]);
    final bool isValid = result[1] as bool;
    if (isValid) {
      Get.offAll(() => Bottom());
    } else {
      Get.offAll(() => LoginView());
    }
  }
}
