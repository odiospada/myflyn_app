import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';
import 'package:myflyn_app/app/utils/constant.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          "안녕하세요,",
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                        SizedBox(height: 8),
                        AppText(
                          "홍길동님",
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xFFEFEFEF),
                          child: Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.grey,
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          child: AppText(
                            "이미지 등록",
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              InkWell(
                onTap: () => Get.toNamed("/campaign"),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xFFF2F2F2),
                  ),
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.fromLTRB(8, 16, 8, 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppText(
                              "나의 캠페인",
                              fontSize: 12,
                            ),
                            Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildCampaignItem("0", "신청"),
                            _buildDivider(),
                            _buildCampaignItem("0", "진행중"),
                            _buildDivider(),
                            _buildCampaignItem("0", "완료"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Menu List
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.menuItems.length,
                    itemBuilder: (context, index) {
                      final item = controller.menuItems[index];
                      final isLast = index == controller.menuItems.length - 1;

                      return Column(
                        children: [
                          ListTile(
                            leading: Image.asset(item.iconPath,
                                width: 24, height: 24),
                            title: AppText(item.title, fontSize: 16),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              if (item.id == Constanta.PROFILE_ID) {
                                Get.toNamed("/profile");
                              }
                            },
                          ),
                          if (isLast) const Divider(height: 1),
                          isLast ? const SizedBox() : const Divider(height: 1),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildCampaignItem(String value, String label) {
    return Column(
      children: [
        AppText(
          value,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF8130EF),
        ),
        const SizedBox(height: 5),
        AppText(
          label,
          fontSize: 14,
          color: Colors.black,
        ),
      ],
    );
  }

  static Widget _buildDivider() {
    return const Icon(
      Icons.chevron_right,
      color: Colors.grey,
    );
  }
}
