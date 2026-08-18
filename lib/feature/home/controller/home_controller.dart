import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:matchup/core/constants/routes/navigation_constants.dart';
import 'package:matchup/core/constants/sounds/sounds.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';

class HomeController extends GetxController with GetTickerProviderStateMixin{

  late final Animation<Offset> alignAnimationMatch;
  late final Animation<Offset> alignAnimationUp;
  late final Animation<double> animationPlayButton;
  late AnimationController _controller;
  late AnimationController controllerPlayButton;
  late AudioPlayer audioPlayer;


  @override
  void onInit() async{

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1600),
      vsync:this,
    )..repeat(reverse: true)..forward();

    alignAnimationMatch = Tween<Offset>(
      begin: Offset(-1,0),
      end: Offset(0,0),
    ).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic));
    alignAnimationUp = Tween<Offset>(
      begin: Offset(1,0),
      end: Offset(0,0),
    ).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutCubic,
      ));

    controllerPlayButton = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync:this,
    )..repeat(reverse: true);

    animationPlayButton = Tween<double>(begin: 0.0, end: 8.0,).animate(CurvedAnimation(
        parent: controllerPlayButton,
        curve: Curves.linear,
      ),);

    if(SettingsService.instance.sounds.isTrue)
      {
        audioPlayer = AudioPlayer()..setAsset(AppSounds.matchUpSound)..play();
      }
    if(SettingsService.instance.music.isTrue)
    {
      SettingsService.instance.musicPlayer.play();
    }

    super.onInit();
  }
  @override
  void onClose() {
    // TODO: implement onClose
    _controller.dispose();
    controllerPlayButton.dispose();
    audioPlayer.dispose();

    super.onClose();
  }

  void goToGameScreen(){
    if(SettingsService.instance.subscription.value || SettingsService.instance.level.value < 4)
      {
        Get.toNamed(Routes.GAME);
      }
    else
      {
        Get.toNamed(Routes.PAYWALL);
      }

  }

}