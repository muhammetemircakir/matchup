import 'package:get/get.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';

import '../base/model/words_model.dart';
import '../init/sqflite/db_helper.dart';

extension WorkoutLocalization on Words? {
   String? get _language => Get.locale?.languageCode;
   DatabaseHelper get databaseManager => DatabaseHelper.instance;

   String? get sourceValue {
     switch (SettingsService.instance.sourceLanguage.value) {
       case "tr":
         return this?.tr;
       case "en":
         return this?.en;
       case "de":
         return this?.de;
       case "es":
         return this?.es;
       case "fr":
         return this?.fr;
       case "it":
         return this?.it;
       case "pt":
         return this?.pt;
       case "sv":
         return this?.sv;
       case "hi":
         return this?.hi;
       case "ur":
         return this?.ur;
       case "ar":
         return this?.ar;
       case "ru":
         return this?.ru;
       case "zh":
         return this?.zh;
       case "ja":
         return this?.ja;
       case "ko":
         return this?.ko;
       case "id":
         return this?.id;
       case "pl":
         return this?.pl;
       case "cs":
         return this?.cs;
       case "ro":
         return this?.ro;
       default:
         return this?.en;
     }
   }

   String? get targetValue {
     switch (SettingsService.instance.targetLanguage.value) {
       case "tr":
         return this?.tr;
       case "en":
         return this?.en;
       case "de":
         return this?.de;
       case "es":
         return this?.es;
       case "fr":
         return this?.fr;
       case "it":
         return this?.it;
       case "pt":
         return this?.pt;
       case "sv":
         return this?.sv;
       case "hi":
         return this?.hi;
       case "ur":
         return this?.ur;
       case "ar":
         return this?.ar;
       case "ru":
         return this?.ru;
       case "zh":
         return this?.zh;
       case "ja":
         return this?.ja;
       case "ko":
         return this?.ko;
       case "id":
         return this?.id;
       case "pl":
         return this?.pl;
       case "cs":
         return this?.cs;
       case "ro":
         return this?.ro;
       default:
         return this?.es;
     }
   }

   String? ravValueForLanguage (String languagaCode) {
     switch (languagaCode) {
       case "tr":
         return this?.tr;
       case "en":
         return this?.en;
       case "de":
         return this?.de;
       case "es":
         return this?.es;
       case "fr":
         return this?.fr;
       case "it":
         return this?.it;
       case "pt":
         return this?.pt;
       case "sv":
         return this?.sv;
       case "hi":
         return this?.hi;
       case "ur":
         return this?.ur;
       case "ar":
         return this?.ar;
       case "ru":
         return this?.ru;
       case "zh":
         return this?.zh;
       case "ja":
         return this?.ja;
       case "ko":
         return this?.ko;
       case "id":
         return this?.id;
       case "pl":
         return this?.pl;
       case "cs":
         return this?.cs;
       case "ro":
         return this?.ro;
       default:
         return this?.en;
     }
   }
}


