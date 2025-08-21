import 'package:get/get.dart';
import 'package:myflyn_app/app/data/menu_item_model.dart';

class HomeController extends GetxController {
  final menuItems = <MenuItemModel>[
    MenuItemModel(
        id: 1, title: "내 정보", iconPath: "assets/icons/user.png", subTitle: ""),
    MenuItemModel(
        id: 2, title: "공지사항", iconPath: "assets/icons/note.png", subTitle: ""),
    MenuItemModel(
        id: 3,
        title: "1:1문의",
        iconPath: "assets/icons/messages.png",
        subTitle: ""),
    MenuItemModel(
        id: 4,
        title: "FAQ",
        iconPath: "assets/icons/message-question.png",
        subTitle: ""),
    MenuItemModel(
        id: 5,
        title: "약관 및 정책",
        iconPath: "assets/icons/task-square.png",
        subTitle: ""),
    MenuItemModel(
        id: 6,
        title: "로그아웃",
        iconPath: "assets/icons/logout.png",
        subTitle: ""),
    MenuItemModel(
        id: 7,
        title: "회원탈퇴",
        iconPath: "assets/icons/break-away.png",
        subTitle: ""),
  ].obs;
}
