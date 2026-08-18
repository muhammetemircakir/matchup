import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/themes/appColors.dart';
import '../utils/box_decoration.dart';
import '../utils/text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.textColor = AppColors.white,
        this.buttonColor = true,
      this.width,
        this.textSize,
      this.height,
      this.textStyle});
  final String text;
  final Color textColor;
  final double? textSize;
  final double? width;
  final double? height;
  final Callback onPressed;
  final TextStyle? textStyle;
  final bool buttonColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height ??6.5.h,
        width: width ?? 80.w,
        decoration: UIBoxDecoration.splashSelect(isMale: buttonColor),
        child: Center(
            child: Text(
          text,
          style: textStyle ?? UiTextStyles.buttonFontStyle(fontSize: textSize,color: textColor),
        )),
      ),
    );
  }
}
