import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/themes/colors.dart';


BoxDecoration customBoxDecoration({
  Color color = Colors.white,
  bool hasShadow = false,
  double borderRadius = 0,
  BorderBox? borderBox,
  ImageProvider<Object>? image,
  BoxFit? fit = BoxFit.contain,
}) =>
    BoxDecoration(
        image: image != null ? DecorationImage(image: image, fit: fit) : null,
        color: color,
        border: borderBox != null
            ? Border.all(
                color: borderBox.color ?? Colors.black,
                width: borderBox.width ?? 1,
                style: borderBox.style ?? BorderStyle.solid,
              )
            : null,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: hasShadow
            ? [
                BoxShadow(
                    color: Colors.black54.withOpacity(0.3),
                    blurRadius: 0.001,
                    offset: Offset(0.0, 0.1))
              ]
            : [],);

class BorderBox {
  BorderBox({this.color, this.width, this.style});

  Color? color;
  double? width;
  BorderStyle? style;
}

class UIBoxDecoration
{

  static BoxDecoration background({Color? color}) =>
      const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors:[
                ColorHelper.SOFT_BLUE,
                ColorHelper.NIGHT_SNOW,
              ]
          ),
      );

  static BoxDecoration gameItem({Color? color1,Color? color2}) =>
      BoxDecoration(
          borderRadius: BorderRadius.circular(15.sp),
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [
                0.1,1
              ],
              colors: [
               color1?? ColorHelper.BORAGE_BLUE,
               color2?? ColorHelper.SOFT_BLUE,
              ]
          ),
          boxShadow: const [
            BoxShadow(
                color: Colors.black26,
                blurRadius:5,
                spreadRadius: 0.0,
                offset: Offset(0,0)
            ),
            BoxShadow(
              color: Colors.black26,
              blurRadius: 0,
              spreadRadius: 0,
              offset: Offset(0,3),
              blurStyle: BlurStyle.inner,
            ),
          ]
      );

  static BoxDecoration circleShadow({Color? color,Color? color2}) =>
      BoxDecoration(
          color: color??ColorHelper.STEM_GREEN,
          shape: BoxShape.circle,
          boxShadow:  [
            BoxShadow(
              color:color2?? ColorHelper.MOSSLANDS,
              blurRadius: 0,
              spreadRadius: 0,
              offset: const Offset(0,3),
              blurStyle: BlurStyle.inner,
            ),
          ]
      );

  static BoxDecoration trueFalse({Color? color}) =>
      BoxDecoration(
          color: color??ColorHelper.NIGHT_SNOW,
          borderRadius: BorderRadius.circular(15.sp),
          border: Border.all(color: Colors.white),
          boxShadow:  [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5,
              spreadRadius: 1,
              offset: const Offset(0,5),
            ),
          ],
      );


  static BoxDecoration paywallButton({Color? color,Color? color2}) =>
      BoxDecoration(
          borderRadius: BorderRadius.circular(30.sp),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color??ColorHelper.ABI_BLUE,
              color2?? ColorHelper.BORAGE_BLUE
            ],
          ),
          boxShadow:  [
            BoxShadow(
              color:color??ColorHelper.ABI_BLUE,
              blurRadius: 10,
            )
          ]
      );



}
