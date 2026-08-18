import 'package:flutter/material.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';

import '../utils/text_styles.dart';
class StepContainer extends StatelessWidget {
  const StepContainer(
      {super.key,
        required this.step,
        required this.stepLength,
        this.height,
        this.childHeight,
        this.width,
        this.childWidth,
        this.stepColor,
        this.backgroundColor
      });
  final int step;
  final int stepLength;
  final double? height;
  final double? childHeight;
  final double? width;
  final double? childWidth;
  final Color? backgroundColor;
  final Color? stepColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
        height:height?? context.dynamicHeight(0.8),
        width: width??200,
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
            color:backgroundColor?? ColorHelper.NIGHT_SNOW,
            borderRadius: BorderRadius.circular(100)
        ),
        child: AnimatedContainer(
          duration: context.lowDuration,
          height:childHeight?? context.dynamicHeight(1),
          width: width!=null ? (width!/stepLength *step) : (200!/stepLength *step)  ,
          decoration: BoxDecoration(
              boxShadow: const [
                BoxShadow(
                    color:  Colors.black26,
                    blurRadius: 5,
                    spreadRadius: 1,
                    offset: Offset(
                        0,5
                    )
                )
              ],
              gradient: LinearGradient(
                colors: [
                  ColorHelper.JANE_PURPLE,
                  ColorHelper.ROYALTY_LOYALTY,
                ],
              ),
              borderRadius: BorderRadius.circular(100)
          ),

        ),
      ),
        Container(
        height:height?? context.dynamicHeight(0.8),
        width: width??200,
        alignment: Alignment.center,
        child: Text("$step/${stepLength}",style: UiTextStyles.normal(),)
      ),
      ],
    );
  }
}
