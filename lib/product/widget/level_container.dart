import 'package:flutter/material.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/product/utils/text_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/image/images.dart';
class LevelContainer extends StatelessWidget {
  const LevelContainer(
      {super.key,
        this.size,
        this.childSize,
        this.fontSize,
        this.iconSize,
        required this.title
      });

  final double? size;
  final double? fontSize;
  final double? childSize;
  final double? iconSize;
  final String title;


  @override
  Widget build(BuildContext context) {
    return Container(
        height: context.dynamicWidht(size??15),
        width: context.dynamicWidht(size??15),
        alignment: Alignment.center,
        color: Colors.transparent,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                height: context.dynamicWidht(childSize??11),
                width: context.dynamicWidht(childSize??11),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorHelper.NIGHT_SNOW,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 0,
                        spreadRadius: 0,
                        offset: Offset(0,3),
                        blurStyle: BlurStyle.inner,
                      )
                    ]
                ),
                child: Text(title,style: UiTextStyles.bold(shadow: true,fontSize: fontSize),),
              ),
            ),
            Positioned(
                top:context.dynamicWidht(2),
                left: context.dynamicWidht(1),
                child: Image.asset(AppImages.starIcons,height: context.dynamicWidht(iconSize??4),fit: BoxFit.fitHeight,)
            ),
            Positioned(
                top:context.dynamicWidht(2),
                right: context.dynamicWidht(1),
                child: Image.asset(AppImages.starIcons,height: context.dynamicWidht(iconSize??4),fit: BoxFit.fitHeight,)
            ),
            Positioned(
                bottom:context.dynamicWidht(0.0),
                right: 0,
                left: 0,
                child: Image.asset(AppImages.starIcons,height: context.dynamicWidht(iconSize??4),fit: BoxFit.fitHeight,)
            ),

          ],
        )
    );
  }
}
