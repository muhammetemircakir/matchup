import 'package:flutter/material.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';

import '../utils/text_styles.dart';
class TimerContainer extends StatelessWidget {
  const TimerContainer(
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
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          height: context.dynamicHeight(1.5),
          width: context.dynamicWidht(60),
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
              color: ColorHelper.JANE_PURPLE,
              borderRadius: BorderRadius.circular(100),
            boxShadow: const [
              BoxShadow(
                color: ColorHelper.BORAGE_BLUE,
                blurRadius: 0,
                spreadRadius: 1,
                offset: Offset(0,2),
                blurStyle: BlurStyle.inner,
              )
            ],
          ),
          child: AnimatedContainer(
            duration: context.lowDuration,
            height: context.dynamicHeight(1.5),
            width: (context.dynamicWidht(60) / stepLength) * (stepLength - step),
            decoration: BoxDecoration(
                color: ColorHelper.IRRIGO_PURPLE,
                borderRadius: BorderRadius.circular(100)
            ),
          ),
        ),
        Positioned(
          left:((context.dynamicWidht(60) / stepLength)* (stepLength - step)) - (context.dynamicWidht(8)/2),
          height: context.dynamicHeight(6),
          width: context.dynamicWidht(9),
          child: Container(
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ColorHelper.NIGHT_SNOW,
              boxShadow: [
                BoxShadow(
                  color: ColorHelper.BORAGE_BLUE,
                  blurRadius: 0,
                  spreadRadius: 1,
                  offset: Offset(0, 2),
                  blurStyle: BlurStyle.inner,
                )
              ],
            ),
            child: Text(step.toString(),style: UiTextStyles.normal(fontWeight: FontWeight.bold),),
          ),
        )
      ],
    );
  }
}
