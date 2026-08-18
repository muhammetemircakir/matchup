import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:matchup/core/base/model/words_model.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';

import '../../../core/constants/sounds/sounds.dart';

class ResultController extends GetxController with GetTickerProviderStateMixin{

  List<Words?>? trueList = Get.arguments['trueList'];
  List<Words?>? falseList = Get.arguments['falseList'];
  RxInt score = Get.arguments['score'];
  RxBool isLevelUp = RxBool(false);
  late AudioPlayer endGamePlayer;


  @override
  void onInit() async{
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      isLevelUp.value = await SettingsService.instance.scoreIncrement(score.value);
      Future.delayed(Duration(milliseconds:4000 )).then((value) => isLevelUp.value=false);
      if(isLevelUp.isFalse && SettingsService.instance.sounds.value){
        endGamePlayer = AudioPlayer()..setAsset(AppSounds.endGame)..play();
      }
    });
    super.onInit();
  }


  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }




}