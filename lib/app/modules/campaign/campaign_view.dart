import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/widgets/app_text.dart';
import 'package:myflyn_app/app/modules/widgets/campaign_card.dart';
import 'campaign_controller.dart';

class CampaignView extends GetView<CampaignController> {
  const CampaignView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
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
                  ],
                ),
                const TabBar(
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: Colors.black,
                  tabs: [
                    Tab(text: "신청"),
                    Tab(text: "진행중"),
                    Tab(text: "완료"),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      Obx(() => ListView.builder(
                            itemCount: controller.menuItems.length,
                            itemBuilder: (context, index) {
                              final item = controller.menuItems[index];
                              return CampaignCard(item: item);
                            },
                          )),
                      const Center(child: AppText("진행중 내용", fontSize: 18)),
                      const Center(child: AppText("완료 내용", fontSize: 18)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
