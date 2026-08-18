import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import '../../core/constants/themes/appColors.dart';
import 'text_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class GetDialog {
  static questionDialog(
          {String? title, String? message, Callback? cancelPress, Callback? confimPress}) =>
      Get.defaultDialog(
        barrierDismissible: false,
        titlePadding: EdgeInsets.only(top: 3.h),
        contentPadding: EdgeInsets.all(15.sp),
        title: title!,
        titleStyle: UiTextStyles.largeBoldFontStyle(),
        middleText: message!,
        middleTextStyle: UiTextStyles.normalBoldFontStyle(),
        confirm: ElevatedButton(
            style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(AppColors.themeColor),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.sp)))),
            onPressed: confimPress,
            child: Text(
              "Evet",
              style: UiTextStyles.smallBoldFontStyle().copyWith(color: AppColors.white),
            )),
        cancel: ElevatedButton(
            style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(AppColors.white),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.sp)))),
            onPressed: cancelPress ??
                () {
                  Get.back();
                },
            child: Text(
              "Hayır",
              style: UiTextStyles.smallBoldFontStyle(),
            )),
      );

  static warningDialog({String? title, String? message, Callback? confimPress}) =>
      Get.defaultDialog(
        barrierDismissible: false,
        titlePadding: EdgeInsets.only(top: 3.h),
        contentPadding: EdgeInsets.all(15.sp),
        title: title!,
        titleStyle: UiTextStyles.largeBoldFontStyle(),
        middleText: message!,
        middleTextStyle: UiTextStyles.normalBoldFontStyle(),
        confirm: ElevatedButton(
            style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(AppColors.themeColor),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.sp)))),
            onPressed: confimPress ??
                () {
                  Get.back();
                },
            child: Text(
              "Tamam",
              style: UiTextStyles.smallBoldFontStyle().copyWith(color: AppColors.white),
            )),
      );
}
