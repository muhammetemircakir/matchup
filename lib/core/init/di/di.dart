import 'package:matchup/core/init/revenueCat/revenueCat.dart';

import '../sqflite/db_helper.dart';
import '/core/init/cache/locale_manager.dart';

class DependencyInjection {
  static init() async {
    await Future.wait([
      LocaleManager.prefrencesInit(),
      DatabaseHelper.instance.getDatabase(),
      RevenueCatHelper.instance.initPlatformState(),
    ]);
  }
}
