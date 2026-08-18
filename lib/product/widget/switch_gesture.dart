import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/image/images.dart';
import '../utils/text_styles.dart';
class SwitchGesture extends StatelessWidget {
   SwitchGesture(
      {super.key,
        required this.isSounds,
        required this.value,
        required this.func,
        this.height,
        this.childHeight,
        this.width,
        this.childWidth,
        this.color,
        this.backgroundColor
      });

  final bool isSounds;
  final RxBool value;
  var func;
  final double? height;
  final double? childHeight;
  final double? width;
  final double? childWidth;
  final Color? backgroundColor;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onHorizontalDragUpdate: (details) {
        func(value:details.primaryDelta! < 0);
      },
      onTap:(){
        func();
      },
      child: Container(
          width: context.dynamicWidht(30),
          height: context.dynamicHeight(5),
          padding: context.paddingLowHorizontal,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.0),
              color:Colors.black.withOpacity(0.2),
          ),
          child: Stack(
            children: [
              Container(
                alignment: Alignment.center,
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(LocaleKeys.settings_on.tr,style: UiTextStyles.bold(shadow: true,fontSize: 12.sp),),
                    Text(LocaleKeys.settings_off.tr,style: UiTextStyles.bold(shadow: true,fontSize: 12.sp),),
                  ],
                ) ,
              ),
              Obx(() => AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment: value.value
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                child: Container(
                  width: context.dynamicWidht(14),
                  height: context.dynamicHeight(4),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: color ??ColorHelper.DRIED_LILAC,
                      image: DecorationImage(image: AssetImage(AppImages.switchIcon))
                  ),
                ),
              ),),
            ],
          )
      ),
    );
  }
}
