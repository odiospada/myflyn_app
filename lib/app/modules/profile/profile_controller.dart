import 'package:get/get.dart';
import 'package:myflyn_app/app/data/menu_item_model.dart';

class ProfileController extends GetxController {
  final menuProfileItems = <MenuItemModel>[
    MenuItemModel(
        id: 1, title: "기본 정보", iconPath: "", subTitle: ""),
    MenuItemModel(
        id: 2,
        title: "비밀번호 설정",
        iconPath: "",
        subTitle: ""),
    MenuItemModel(
        id: 3,
        title: "관심 카테고리",
        iconPath: "",
        subTitle: ""),
  ].obs;
}
