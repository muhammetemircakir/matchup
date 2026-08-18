import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/lotties/lotties.dart';
import '../utils/text_styles.dart';
import 'level_container.dart';


class LevelUpOld extends StatefulWidget {
  const LevelUpOld(
      {super.key,});


  @override
  State<LevelUpOld> createState() => _LevelUpOldState();
}

class _LevelUpOldState extends State<LevelUpOld> with TickerProviderStateMixin{
  late final Animation<Offset> animationOld;
  late final Animation<Offset> animationNew;
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync:this,
    )..repeat(reverse: true)..forward();

    animationOld = Tween<Offset>(
      begin: Offset(0,0),
      end: Offset(1,0),
    ).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic));
    animationNew = Tween<Offset>(
      begin: Offset(-1,0),
      end: Offset(0,0),
    ).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Container(
          color: Colors.black.withOpacity(0.8),
          alignment: Alignment.topCenter,
          child: Container(
            alignment: Alignment.center,
            height: context.dynamicHeight(30),
            child: Text("level Up",style: UiTextStyles.primary(color: ColorHelper.NIGHT_SNOW,fontSize: 30.sp,shadow: true)),
          ),
        ),
        Align(
            child: LevelContainer(title: "",size: 60,childSize: 55,fontSize: 40.sp,iconSize:15,)
        ),
        Align(
          alignment: Alignment.center,
          child: SlideTransition(
            position: animationOld,
            child: Container(
              width: context.dynamicWidht(100),
              alignment: Alignment.center,
              child: Obx(()=>Text(
                  (SettingsService.instance.level.value-1).toString(),
                  style: UiTextStyles.bold(fontSize: 50.sp,shadow: true)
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
                  style: UiTextStyles.bold(fontSize: 50.sp,shadow: true)
              ),)
            ),
          ),
        ),
        LottieBuilder.asset(AppLotties.confetti,height: context.dynamicHeight(100),),
      ],
    ) ;
  }
}
