import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';
import 'package:myflyn_app/app/utils/constant.dart';
import 'profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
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
                  "캠페인 매칭",
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: Obx(
                    () => ListView.builder(
                      itemCount: controller.menuProfileItems.length,
                      itemBuilder: (context, index) {
                        final item = controller.menuProfileItems[index];
                        final isLast =
                            index == controller.menuProfileItems.length - 1;

                        return Column(
                          children: [
                            ListTile(
                              leading: AppText(item.title, fontSize: 16),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () {
                                if (item.id == Constanta.PROFILE_DETAIL_ID) {
                                  Get.toNamed("/profile_detail");
                                }

                                if (item.id == Constanta.PASSWORD_SETTING_ID) {
                                  Get.toNamed("/password_setting");
                                }
                              },
                            ),
                            if (isLast) const Divider(height: 1),
                            isLast
                                ? const SizedBox()
                                : const Divider(height: 1),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
