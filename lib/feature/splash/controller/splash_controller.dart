import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/constants/routes/navigation_constants.dart';
import '../../../core/init/settingsService/settings_service.dart';

class SplashController extends GetxController {
  @override
  void onInit()async{
    WidgetsFlutterBinding.ensureInitialized();
    await Future.wait([

      SettingsService.instance.init()
    ]);
    await Future.delayed(const Duration(seconds: 1));
    Get.offNamed(Routes.HOME);

    super.onInit();
  }
}
