import 'package:get/get.dart';
import 'package:myflyn_app/app/data/menu_item_model.dart';

class CampaignController extends GetxController {
  final menuItems = <MenuItemModel>[
    MenuItemModel(
        id: 1,
        title: "회사명 나오는 자리",
        iconPath: "assets/images/image_0.png",
        subTitle: "소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나..."),
    MenuItemModel(
        id: 2,
        title: "회사명 나오는 자리",
        iconPath: "assets/images/image_1.png",
        subTitle: "소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나..."),
    MenuItemModel(
        id: 3,
        title: "회사명 나오는 자리",
        iconPath: "assets/images/image_2.png",
        subTitle: "소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나..."),
    MenuItemModel(
        id: 4,
        title: "회사명 나오는 자리",
        iconPath: "assets/images/image_3.png",
        subTitle: "소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나..."),
    MenuItemModel(
        id: 5,
        title: "회사명 나오는 자리",
        iconPath: "assets/images/image_4.png",
        subTitle: "소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나..."),
  ].obs;
}
