import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:matchup/core/constants/image/images.dart';
import 'package:matchup/core/constants/routes/navigation_constants.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/product/utils/box_decoration.dart';
import 'package:matchup/product/utils/text_styles.dart';
import 'package:matchup/product/widget/level_container.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../core/init/settingsService/settings_service.dart';
import '../../../product/widget/step_workouts_container.dart';
import '../controller/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          decoration: UIBoxDecoration.background().copyWith(image: DecorationImage(
                  image: AssetImage(AppImages.background),
                  fit: BoxFit.fill
              )),
          child: Column(
            children: [
              Spacer(),
              Expanded(flex: 3, child: appBarRow(context)),
              const Spacer(flex: 2),
              Expanded(flex: 2, child: buildRowTitle(context)),
              const Spacer(flex: 2),
              Expanded(flex: 5, child: buildPlayButton()),
              const Spacer(flex: 4),
              Expanded(flex: 3, child: bottomContainer(context)),
            ],
          ),
        )
    );
  }

  Row appBarRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Obx(() =>
            LevelContainer(title: "${SettingsService.instance.level.value}",
              fontSize: 18.sp,)),
        Obx(() =>
            StepContainer(
              step: SettingsService.instance.levelScore.value,
              stepLength: SettingsService.instance.levelUpScore.value,
              width: context.dynamicWidht(45),
              height: context.dynamicHeight(2.5),
              childHeight: context.dynamicHeight(2.5),

            )),
      ],
    );
  }

  Row buildRowTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        buildAlignTransition(context: context,
            title: "Match",
            animation: controller.alignAnimationMatch),
        context.sizedBoxlow,
        buildAlignTransition(context: context,
            title: "Up",
            animation: controller.alignAnimationUp,
            color: ColorHelper.NIGHT_SNOW),

      ],
    );
  }

  SlideTransition buildAlignTransition(
      {required BuildContext context, required String title, required Animation<
          Offset> animation, Color? color}) {
    return SlideTransition(
      position: animation,
      child: Text(
          title,
          style: UiTextStyles.title(color: color)
      ),
    );
  }

  AnimatedBuilder buildPlayButton() {
    return AnimatedBuilder(
      animation: controller.animationPlayButton,
      builder: (context, child) {
        return GestureDetector(
          onTap: controller.goToGameScreen,
          child: Container(
              width: context.dynamicWidht(40),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.white,
                    blurRadius: 5,
                    spreadRadius: controller.animationPlayButton.value,
                  )
                ],
                gradient: const RadialGradient(
                  colors: [
                    ColorHelper.JANE_PURPLE,
                    ColorHelper.ROYALTY_LOYALTY,
                  ],
                ),
              ),
              child: Row(
                children: [
                  Spacer(flex: 2,),
                  Expanded(flex: 20,
                    child: Image.asset(AppImages.playIcons, color: Colors.white,
                        height: context.dynamicHeight(6),
                        fit: BoxFit.contain),),
                  Spacer(flex: 1,),
                ],
              )
          ),
        );
      },
    );
  }

  Container bottomContainer(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: () => Get.toNamed(Routes.SETTINGS),
            child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        spreadRadius: 1,
                        blurRadius: 10
                    )
                  ],
                ),
                child: Image.asset(
                  AppImages.settingButton, height: context.dynamicHeight(8),
                )
            ),),
          InkWell(
            onTap: () =>
                Get.toNamed(Routes.PAYWALL),
            child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        spreadRadius: 1,
                        blurRadius: 10
                    )
                  ],
                ),
                child: Obx(() {
                  return Image.asset(
                      SettingsService.instance.subscription.value
                          ? AppImages.premiumButton
                          : AppImages.noPremiumButton,
                      height: context.dynamicHeight(8));
                })
            ),),
          InkWell(
            onTap: ()async {
              if (await InAppReview.instance.isAvailable()) {
                InAppReview.instance.requestReview();
              }
            },
            child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.white.withOpacity(0.7),
                        spreadRadius: 1,
                        blurRadius: 10
                    )
                  ],
                ),
                child: Image.asset(
                  AppImages.reviewButton, height: context.dynamicHeight(8),
                )
            ),)

        ],
      ),
    );
  }

}
