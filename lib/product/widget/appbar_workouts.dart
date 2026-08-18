import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matchup/core/extension/context_extension.dart';
import '../utils/icons/icons.dart';

class Appbar extends PreferredSize {
  final Widget? title;
  final List<Widget>? actions;

  Appbar(
      {super.key,  this.title,this.actions})
      : super(
    preferredSize: Size.fromHeight(Get.context!.dynamicHeight(6)),
    child: AppBar(
      centerTitle: true,
      elevation: 0,
      leading: IconButton(icon:UIicon.back(),onPressed:Get.back,),
      title: title,
      actions:actions?? [],
    ),
  );


}

