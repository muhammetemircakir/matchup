import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matchup/core/extension/context_extension.dart';
import '../../../core/constants/image/images.dart';
import '../../../product/utils/box_decoration.dart';
import '../controller/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: UIBoxDecoration.background(),
        alignment: Alignment.center,
        child:SizedBox(
          height: context.dynamicWidht(60),
          width: context.dynamicWidht(60),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: Image.asset(AppImages.logo,fit: BoxFit.cover,)
          ),
        )
      ),
    );
  }
}
