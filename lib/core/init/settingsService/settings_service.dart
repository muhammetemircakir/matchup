
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:just_audio/just_audio.dart';
import 'package:matchup/core/extension/preference_extension.dart';
import 'package:matchup/core/init/cache/locale_manager.dart';

import '../../constants/sounds/sounds.dart';

class SettingsService {
  RxBool subscription = RxBool(false);
  RxBool vibration = RxBool(true);
  RxBool sounds = RxBool(true);
  RxBool music = RxBool(true);
  RxString targetLanguage = RxString("");
  RxString sourceLanguage = RxString("");
  RxInt level = RxInt(1);
  RxInt levelScore = RxInt(0);
  RxInt levelUpScore = RxInt(250);
  RxInt bestScore = RxInt(0);
  late AudioPlayer musicPlayer;



  static final SettingsService _instance = SettingsService._internal();
  static SettingsService get instance => _instance;
  SettingsService._internal();

  Future init() async
  {
    subscription.value  = LocaleManager.instance.getBoolValue(PreferenceEnum.SUBSCRIPTION.rawValue)??false;
    level.value  = LocaleManager.instance.getIntValue(PreferenceEnum.LEVEL.rawValue)??1;
    levelScore.value  = LocaleManager.instance.getIntValue(PreferenceEnum.LEVEL_SCORE.rawValue)??0;
    bestScore.value  = LocaleManager.instance.getIntValue(PreferenceEnum.BEST_SCORE.rawValue)??0;
    vibration.value  = LocaleManager.instance.getBoolValue(PreferenceEnum.VIBRATION.rawValue)??true;
    sounds.value  = LocaleManager.instance.getBoolValue(PreferenceEnum.SOUNDS.rawValue)??true;
    music.value  = LocaleManager.instance.getBoolValue(PreferenceEnum.MUSIC.rawValue)??true;
    targetLanguage.value  = LocaleManager.instance.getStringValue(PreferenceEnum.TARGET_LANGUAGE.rawValue) ?? targetInitValue;
    sourceLanguage.value  = LocaleManager.instance.getStringValue(PreferenceEnum.SOURCE_LANGUAGE.rawValue) ?? sourceInitValue;
    levelUpScore.value = levelUpScoreList[level.value-1];
    musicPlayer = AudioPlayer()..setAsset(AppSounds.music)..setLoopMode(LoopMode.all);

  }

  Future<void> updateSubscription(bool value)async{
    subscription.value = value;
    await LocaleManager.instance.setBoolValue(PreferenceEnum.SUBSCRIPTION.rawValue, subscription.value);
  }

  Future<void> changeSound({bool? value})async{
    sounds.value = value ?? !sounds.value;
    await LocaleManager.instance.setBoolValue(PreferenceEnum.SOUNDS.rawValue, sounds.value);
  }

  Future<void> changeVibration({bool? value})async{
    vibration.value = value?? !vibration.value;
    await LocaleManager.instance.setBoolValue(PreferenceEnum.VIBRATION.rawValue, vibration.value);
  }

  Future<void> changeMusic({bool? value})async{
    music.value = value?? !music.value;
    music.value? musicPlayer.play():musicPlayer.stop();
    await LocaleManager.instance.setBoolValue(PreferenceEnum.MUSIC.rawValue, music.value);
  }

  Future<void> changeSourceLanguage({String? value})async{

    if(targetLanguage.value == value)
    {
      targetLanguage.value = sourceLanguage.value;
    }
    sourceLanguage.value = value?? sourceLanguage.value;
    await LocaleManager.instance.setStringValue(PreferenceEnum.SOURCE_LANGUAGE.rawValue, sourceLanguage.value);
    await LocaleManager.instance.setStringValue(PreferenceEnum.TARGET_LANGUAGE.rawValue, targetLanguage.value);
  }

  Future<void> changeTargetLanguage({String? value})async{
    if(sourceLanguage.value == value)
    {
      sourceLanguage.value = targetLanguage.value;
    }
    targetLanguage.value = value?? targetLanguage.value;

    await LocaleManager.instance.setStringValue(PreferenceEnum.TARGET_LANGUAGE.rawValue, targetLanguage.value);
    await LocaleManager.instance.setStringValue(PreferenceEnum.SOURCE_LANGUAGE.rawValue, sourceLanguage.value);
  }



  String get sourceInitValue {
    switch (Get.locale?.languageCode) {
      case "en":
        return "fr";
      default:
        return "en";
    }
  }

  String get targetInitValue {
    switch (Get.locale?.languageCode) {
      case "en":
        return "en";
      case "tr":
        return "tr";
      case "de":
        return "de";
      case "es":
        return "es";
      case "fr":
        return "fr";
      case "it":
        return "it";
      case "pt":
        return "pt";
      case "sv":
        return "sv";
      case "hi":
        return "hi";
      case "ur":
        return "ur";
      case "ar":
        return "ar";
      case "ru":
        return "ru";
      case "zh":
        return "zh";
      case "ja":
        return "ja";
      case "ko":
        return "ko";
      case "id":
        return "id";
      case "pl":
        return "pl";
      case "cs":
        return "cs";
      case "ro":
        return "ro";

      default:
        return "es";
    }
  }

  Future<bool> scoreIncrement (int value)async{
    bool boolValue = false;

    levelScore.value += value;
    if(levelScore.value >= levelUpScore.value)
      {
       levelScore.value = 0;
       level.value++;
       levelUpScore.value = levelUpScoreList[level.value-1];
       boolValue = true;
      }
    await controlBestScore(value);
    await LocaleManager.instance.setIntValue(PreferenceEnum.LEVEL_SCORE.rawValue, levelScore.value);
    await LocaleManager.instance.setIntValue(PreferenceEnum.LEVEL.rawValue, level.value);

    return boolValue;
  }
  Future<void> controlBestScore(int value)async{
    if(bestScore <= value)
      {
        bestScore.value = value;
        await LocaleManager.instance.setIntValue(PreferenceEnum.BEST_SCORE.rawValue, bestScore.value);
      }
  }

  List<int> levelUpScoreList = [
    300,
    350,
    400,
    450,
    500,
    550,
    600,
    650,
    700,
    750,
    800,
    850,
    900,
    950,
    1000,
    1050,
    1100,
    1150,
    1200,
    1250,
    1300,
    1350,
    1400,
    1450,
    1500,
    1550,
    1600,
    1650,
    1700,
    1750,
    1800,
    1850,
    1900,
    1950,
    2000,
  ];
}