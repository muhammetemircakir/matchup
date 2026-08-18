import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app/app_constants.dart';

import '../cache/locale_manager.dart';

class ThemeService {
  LocaleManager? localService = LocaleManager.instance;

  bool isSavedDarkMode() {
    return localService!.getBoolValue(ApplicationConstants.THEME)??false;
  }

  ThemeMode getTheme() {
    return isSavedDarkMode() == true ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> setTheme(bool value) async {
    await localService!.setBoolValue(ApplicationConstants.THEME, value);
  }

  Future<void> changeTheme() async {
    Get.changeThemeMode(isSavedDarkMode() == false ? ThemeMode.dark : ThemeMode.light);
    await setTheme(!isSavedDarkMode());
  }
}
