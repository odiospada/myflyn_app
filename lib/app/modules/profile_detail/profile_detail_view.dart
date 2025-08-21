import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';
import 'package:myflyn_app/app/modules/widgets/button.dart';
import 'package:myflyn_app/app/modules/widgets/textfield.dart';
import 'profile_detail_controller.dart';

class ProfileDetailView extends GetView<ProfileDetailController> {
  const ProfileDetailView({super.key});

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
                title: "아이디",
                initialValue: "asdf123",
                readOnly: true,
              ),
              const LabeledTextField(
                title: "이메일",
                initialValue: "asdf123@naver.com",
              ),
              LabeledTextField(
                title: "휴대폰 번호",
                initialValue: "010-1234-5678",
                haveButton: true,
                buttonText: "변경하기",
                onButtonPressed: () {},
              ),
              const LabeledTextField(
                title: "닉네임",
                initialValue: "장발산",
              ),
              const LabeledTextField(
                title: "인스타그램 아이디",
                initialValue: "ffkdo_sa",
              ),
              const LabeledTextField(
                title: "대표 작업 링크",
                initialValue: "https://www.naver.com/",
              ),
              const LabeledTextField(
                title: "휴대폰 번호",
                initialValue: "010-1234-5678",
              ),
              const LabeledTextField(
                title: "포트폴리오",
                initialValue: "포트폴리오.pdf",
              ),
            ],
          ),
        ),
      )),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomElevatedButton(text: "저장하기", onPressed: () {}),
      ),
    );
  }
}
