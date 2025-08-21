import 'package:get/get.dart';
import 'package:myflyn_app/app/modules/campaign/campaign_binding.dart';
import 'package:myflyn_app/app/modules/campaign/campaign_view.dart';
import 'package:myflyn_app/app/modules/home/home_binding.dart';
import 'package:myflyn_app/app/modules/home/home_view.dart';
import 'package:myflyn_app/app/modules/password_setting.dart/password_setting_binding.dart';
import 'package:myflyn_app/app/modules/password_setting.dart/password_setting_view.dart';
import 'package:myflyn_app/app/modules/profile/profile_binding.dart';
import 'package:myflyn_app/app/modules/profile/profile_view.dart';
import 'package:myflyn_app/app/modules/profile_detail/profile_detail_binding.dart';
import 'package:myflyn_app/app/modules/profile_detail/profile_detail_view.dart';
import 'package:myflyn_app/app/modules/splash/splash_binding.dart';
import 'package:myflyn_app/app/modules/splash/splash_view.dart';

class AppPages {
  static const initial = '/';

  static final routes = [
    GetPage(
      name: '/',
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: '/home',
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
     GetPage(
      name: '/campaign',
      page: () => const CampaignView(),
      binding: CampaignBinding(),
    ),
    GetPage(
      name: '/profile',
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: '/profile_detail',
      page: () => const ProfileDetailView(),
      binding: ProfileDetailBinding(),
    ),
    GetPage(
      name: '/password_setting',
      page: () => const PasswordSettingView(),
      binding: PasswordSettingBinding(),
    ),
  ];
}
