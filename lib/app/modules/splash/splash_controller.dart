import 'package:get/get.dart';

class SplashController extends GetxController {

 @override
  void onInit() {
    Future.delayed(const Duration(seconds: 2), () {
      Get.offNamed('/home');
    });
    super.onInit();
  }
}
