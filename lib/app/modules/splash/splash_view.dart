import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';
import 'splash_controller.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  final SplashController controller = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        backgroundColor: Color(0xFF440D7E),
        body: Center(
          child: AppText(
            "my FlYN",
            fontWeight: FontWeight.w600,
            fontSize: 40,
            textCase: TextCase.uppercase,
            color: Colors.white,
          ),
        ));
  }
}
