import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';
import 'package:myflyn_app/app/modules/widgets/button.dart';
import 'package:myflyn_app/app/modules/widgets/textfield.dart';
import 'password_setting_controller.dart';

class PasswordSettingView extends GetView<PasswordSettingController> {
  const PasswordSettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 13),
                child: InkWell(
                  onTap: () => Get.back(),
                  child: const Icon(
                    Icons.arrow_back_ios_new_outlined,
                    size: 24,
                  ),
                ),
              ),
              const AppText(
                "기본정보",
                fontSize: 28,
                fontWeight: FontWeight.w600,
              ),
              const SizedBox(
                height: 20,
              ),
              const LabeledTextField(
                title: "기본 비밀번호",
                hintText: "8-16자리 영문, 숫자, 특수문자 조합",
                isMandatory: true,
              ),
              const LabeledTextField(
                title: "새 비밀번호",
                hintText: "8-16자리 영문, 숫자, 특수문자 조합",
                isMandatory: true,
              ),
              const LabeledTextField(
                title: "비밀번호 확인",
                hintText: "비밀번호를 재입력해 주세요.",
                isMandatory: true,
              ),
            ],
          ),
        ),
      )),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomElevatedButton(text: "완료", onPressed: () {}),
      ),
    );
  }
}
