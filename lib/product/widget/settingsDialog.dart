
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/product/utils/box_decoration.dart';
import 'package:matchup/product/widget/switch_gesture.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/image/images.dart';
import '../../core/init/settingsService/settings_service.dart';
import '../utils/text_styles.dart';
class SettingsDialog extends StatelessWidget {
  const SettingsDialog(
      {super.key,

        this.height,
        this.childHeight,
        this.width,
        this.childWidth,
        this.stepColor,
        this.backgroundColor
      });

  final double? height;
  final double? childHeight;
  final double? width;
  final double? childWidth;
  final Color? backgroundColor;
  final Color? stepColor;

  @override
  Widget build(BuildContext context) {
    return  Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: context.dynamicWidht(70),
          height: context.dynamicHeight(35),
          decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [
                    ColorHelper.IRRIGO_PURPLE,
                    ColorHelper.SOFT_BLUE,
                  ]
              ),
              border: Border.all(
                  color: Colors.white,
                  width: 10.sp
              ),
              borderRadius: BorderRadius.circular(30.sp)
          ),
          child: Column(
            children: [
              Expanded(child: Center(child: Text(LocaleKeys.settings_title.tr,style: UiTextStyles.bold(shadow: true,fontSize: 18.sp),))),
              Expanded(
                  child: buildRow(
                      context:context,
                      title: LocaleKeys.settings_sounds.tr,
                      image: AppImages.soundOn,
                      image2: AppImages.soundOff,
                      isSound: true,
                      func: SettingsService.instance.changeSound,
                      value: SettingsService.instance.sounds,
                  )
              ),
              Expanded(
                  child: buildRow(
                      context:context,
                      title: LocaleKeys.settings_music.tr,
                      image: AppImages.musicOn,
                      image2: AppImages.musicOff,
                      isSound: true,
                      func: SettingsService.instance.changeMusic,
                      value: SettingsService.instance.music,
                  )
              ),
              Expanded(
                  child: buildRow(
                      context:context,
                      title: LocaleKeys.settings_vibration.tr,
                      image: AppImages.vibrationOn,
                      image2: AppImages.vibrationOff,
                      isSound: false,
                      func: SettingsService.instance.changeVibration,
                      value: SettingsService.instance.vibration
                  )
              ),
              Expanded(child: InkWell(
                onTap: Get.back,
                child: Container(
                  margin: context.paddingLow,
                  width: context.dynamicWidht(30),
                  height: context.dynamicHeight(10),
                  alignment: Alignment.center,
                  decoration: UIBoxDecoration.gameItem(),
                  child: Text(LocaleKeys.appConstant_close.tr,style: UiTextStyles.bold(shadow: true),),
                ),
              )),
            ],
          ),

        )
    );
  }

  Container buildRow({required BuildContext context,required var func,required String title,required String image ,required String image2,required bool isSound,required RxBool value })
  {
    return Container(
      padding: context.paddingLow,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(child: Row(
            children: [
              Obx(() => Image.asset(value.value?image:image2,color: Colors.white,height:context.dynamicHeight(4),),),
              Padding(
                padding: context.paddingLowHorizontal,
                child: Text(title,style: UiTextStyles.bold(shadow: true),),
              ),
            ],
          ),),
          Expanded(child: SwitchGesture(
            value: value,
            isSounds: isSound,
            func:func ,

          ),),
        ],
      ),
    );
  }
}
