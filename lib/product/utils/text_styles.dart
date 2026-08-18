import 'package:flutter/material.dart';
import 'package:matchup/core/constants/themes/fontFamilies.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UiTextStyles {

  static TextStyle title({double? fontSize, Color? color, double? height,FontWeight? fontWeight}) {
    return TextStyle(
      inherit: false,
      fontFamily: FontFamilyHelper.jumboSaleTrial,
      fontSize: fontSize ?? 34.sp,
      color: color ?? Colors.white,
      shadows: [
        Shadow(
          color: Colors.black.withOpacity(0.6),
          blurRadius: 5,
          offset: Offset(0, 5)
        )
      ],

    );
  }


  static TextStyle primary({double? fontSize, Color? color, double? height,FontWeight? fontWeight,bool? shadow}) {
    return TextStyle(
      inherit: false,
      fontFamily: FontFamilyHelper.agbalumo,
      fontSize: fontSize ?? 18.sp,
      color: color ?? Colors.white,
      fontWeight: fontWeight?? FontWeight.bold,
      shadows: shadow !=false ?[
        Shadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 5,
            offset: Offset(0, 1)
        )
      ]:null,
    );
  }


  static TextStyle normal({double? fontSize, Color? color,FontWeight? fontWeight,bool? shadow}) {
    return TextStyle(
        inherit: false,
        color: color ?? Colors.white,
        fontSize:fontSize?? 15.sp,
        fontWeight: fontWeight?? FontWeight.normal,
        shadows:shadow ==true ? [
          Shadow(
              color: Colors.black,
              offset: Offset(0,1),
              blurRadius: 5
          )
        ]:null
    );
  }

  static TextStyle bold({double? fontSize, Color? color,FontWeight? fontWeight,bool? shadow}) {
    return TextStyle(
        inherit: false,
        color: color ?? Colors.white,
        fontSize:fontSize?? 15.sp,
        fontWeight: fontWeight?? FontWeight.bold,
        shadows:shadow ==true ? [
        Shadow(
          color: Colors.white,
          blurRadius: 8
        )
      ]:null
    );
  }



}
