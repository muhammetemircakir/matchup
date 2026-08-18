import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lottie/lottie.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/image/images.dart';
import '../../core/constants/lotties/lotties.dart';
import '../../core/constants/sounds/sounds.dart';
import '../utils/text_styles.dart';
import 'level_container.dart';


class LevelUp extends StatefulWidget {
  const LevelUp(
      {super.key,});


  @override
  State<LevelUp> createState() => _LevelUpState();
}

class _LevelUpState extends State<LevelUp> with TickerProviderStateMixin{
  late final Animation<Offset> animationOld;
  late final Animation<Offset> animationNew;
  late AnimationController _controller;
  late Animation<double> rotationAnimation;
  late AudioPlayer audioLevelUp;

  RxDouble scale = RxDouble(1);

  @override
  void initState() {
    audioLevelUp = AudioPlayer()..setAsset(AppSounds.levelUp)..play();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync:this,
    )..repeat(reverse: false)..forward();
    
    animationOld = Tween<Offset>(
      begin: Offset(0,0),
      end: Offset(1,0),
    ).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic));
    animationNew = Tween<Offset>(
      begin: Offset(-1,0),
      end: Offset(0,0),
    ).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic));

    rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );

    Future.delayed(Duration(milliseconds: 3000)).then((value) {
        scale.value = 0;
    });
    _controller.forward();


    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Container(
          height: context.dynamicHeight(150),
          width: context.dynamicWidht(100),
          color: Colors.black.withOpacity(0.3),
        ),
        Align(
          child: Obx(()=>AnimatedContainer(
              duration:Duration(milliseconds: 500) ,
              height: context.dynamicHeight(scale.value *40),
              child: Column(
                children: [
                  Expanded(flex: 2,child: Image.asset(AppImages.levelCrown),),
                  Expanded(flex: 5,child: Stack(
                    children: [
                      RotationTransition(
                        turns: rotationAnimation,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage(AppImages.levelUp),
                              fit: BoxFit.contain,
                            ),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 10,
                                  spreadRadius: 1
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                          child: Column(
                            children: [
                              Expanded(flex: 17,child:Obx(()=>AnimatedContainer(
                                duration:Duration(milliseconds: 500) ,
                                color: Colors.transparent,
                                alignment: Alignment.bottomCenter,
                                child: Text(LocaleKeys.appConstant_level.tr.toUpperCase(),style: UiTextStyles.title(fontSize: scale.value * 20.sp),),
                              ))),
                              Expanded(flex: 46,child:Container(
                                  alignment: Alignment.center,
                                  color: Colors.red.withOpacity(0.0),
                                  child: Column(
                                    children: [
                                      Expanded(child: Padding(
                                        padding:EdgeInsets.only(top:8.sp),
                                        child: Image.asset(AppImages.starIcons,),
                                      )),
                                      Expanded(flex: 2,child: Stack(
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: SlideTransition(
                                              position: animationOld,
                                              child: Container(
                                                  width: context.dynamicWidht(100),
                                                  alignment: Alignment.center,
                                                  child: Obx(()=>Text(
                                                      (SettingsService.instance.level.value-1).toString(),
                                                      style: UiTextStyles.bold(fontSize: 30.sp,shadow: true)
                                                  ),)
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.center,
                                            child: SlideTransition(
                                              position: animationNew,
                                              child: Container(
                                                  width: context.dynamicWidht(100),
                                                  alignment: Alignment.center,
                                                  child: Obx(()=>Text(
                                                      (SettingsService.instance.level.value).toString(),
                                                      style: UiTextStyles.bold(fontSize: 30.sp,shadow: true)
                                                  ),)
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),),
                                      Spacer(),
                                    ],
                                  )
                              )),
                              Spacer(flex: 17,)
                            ],
                          )
                      ),

                    ],
                  ),),
                ],
              )
          ),)
        ),
        LottieBuilder.asset(AppLotties.confetti,height: context.dynamicHeight(100),),
      ]
    ) ;
  }
}
