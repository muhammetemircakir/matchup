import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../core/constants/themes/appColors.dart';

class UIicon
{


  static Icon cancel({double? size,Color? color}) {
    return Icon(
      Icons.cancel,
      size:size?? 22.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon close({double? size,Color? color}) {
    return Icon(
      Icons.close,
      size:size?? 22.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon back({double? size,Color? color}) {
    return Icon(
      Icons.arrow_back_ios,
      size:size?? 20.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon forth({double? size,Color? color}) {
    return Icon(
      Icons.arrow_forward_ios,
      size:size?? 18.sp,
      color:color
    );
  }

  static Icon up({double? size,Color? color}) {
    return Icon(
      Icons.keyboard_arrow_up,
      size:size?? 22.sp,
      color:color
    );
  }

  static Icon favorite({double? size,Color? color}) {
    return Icon(
      Icons.stars_rounded,
      size:size?? 22.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon timer({double? size,Color? color}) {
    return Icon(
      Icons.timer_outlined,
      size:size?? 16.sp,
      color:color??ColorHelper.CARBON,
    );
  }

  static Icon area({double? size,Color? color}) {
    return Icon(
      Icons.data_saver_on_sharp,
      size:size?? 16.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon search({double? size,Color? color}) {
    return Icon(
      Icons.search,
      size:size?? 18.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon check({double? size,Color? color}) {
    return Icon(
      Icons.check,
      size:size?? 20.sp,
      color:color??ColorHelper.CARBON,
    );
  }

  static Icon refresh({double? size,Color? color}) {
    return Icon(
      Icons.refresh,
      size:size?? 20.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon person({double? size,Color? color}) {
    return Icon(
      Icons.person,
      size:size?? 20.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon date({double? size,Color? color}) {
    return Icon(
      Icons.date_range,
      size:size?? 20.sp,
      color:color?? ColorHelper.CARBON,
    );
  }
  static Icon subscription({double? size,Color? color}) {
    return Icon(
      Icons.fitbit,
      size:size?? 20.sp,
      color:color?? ColorHelper.CARBON,
    );
  }

  static Icon review({double? size,Color? color}) {
    return Icon(
      Icons.star,
      size:size?? 20.sp,
      color:color?? ColorHelper.CARBON,
    );
  }




  static Icon volume({double? size,Color? color}) {
    return Icon(
      Icons.volume_up_sharp,
      size:size?? 22.sp,
      color:color?? Get.context!.theme.iconTheme.color
    );
  }

  static Icon mute({double? size,Color? color}) {
    return Icon(
      Icons.volume_off_rounded,
      size:size?? 22.sp,
      color:color?? Get.context!.theme.iconTheme.color
    );
  }



}
