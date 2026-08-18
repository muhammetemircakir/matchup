import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../core/constants/themes/appColors.dart';
import '../../core/extension/context_extension.dart';
import '../../core/init/lang/locales.g.dart';
import '../utils/icons/icons.dart';


class FavoritesContainer extends StatelessWidget {
   FavoritesContainer(
      {super.key,
        this.height,
        this.title,
        this.onTap});

  final Function()? onTap;
  double? height;
  String? title;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height?? context.dynamicHeight(8),
        alignment: Alignment.center,
        color: AppColors.white,
        child:  ListTile(
          leading: UIicon.favorite(),
          trailing: UIicon.forth(),
          title: Text(title??LocaleKeys.appConstant_favorites.tr),
        ),
      ),
    );
  }
}
