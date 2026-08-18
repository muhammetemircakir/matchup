// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';
import 'package:matchup/feature/game/binding/game_binding.dart';
import 'package:matchup/feature/game/view/game_screen.dart';
import 'package:matchup/feature/home/binding/home_binding.dart';
import 'package:matchup/feature/home/view/home_screen.dart';
import 'package:matchup/feature/paywall/binding/paywall_binding.dart';
import 'package:matchup/feature/paywall/view/paywall_screen.dart';
import 'package:matchup/feature/result/binding/result_binding.dart';
import 'package:matchup/feature/result/view/result_screen.dart';
import 'package:matchup/feature/settings/binding/settings_binding.dart';
import 'package:matchup/feature/settings/view/settings_screen.dart';
import 'package:matchup/feature/splash/binding/splash_binding.dart';
import 'package:matchup/feature/splash/view/splash_screen.dart';

import '../../constants/routes/navigation_constants.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final List<GetPage>routes = [

    GetPage(
        name: Routes.SPLASH,
        page: () => const SplashScreen(),
        binding: SplashBinding(),
        transition: Transition.rightToLeft,
    ),

    GetPage(
        name: Routes.HOME,
        page: () => const HomeScreen(),
        binding: HomeBinding(),
        transition: Transition.rightToLeft,
    ),

    GetPage(
        name: Routes.GAME,
        page: () => const GameScreen(),
        binding: GameBinding(),
        transition: Transition.rightToLeft,
      
    ),

    GetPage(
        name: Routes.SETTINGS,
        page: () => const SettingsScreen(),
        binding: SettingsBinding(),
        transition: Transition.rightToLeft
    ),

    GetPage(
        name: Routes.RESULT,
        page: () => const ResultScreen(),
        binding: ResultBinding(),

        transition: Transition.rightToLeftWithFade
    ),

    GetPage(
        name: Routes.PAYWALL,
        page: () => const PaywallScreen(),
        binding: PaywallBinding(),
        transition: Transition.rightToLeftWithFade
    ),

  ];

}
