import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matchup/core/constants/image/images.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/extension/localization_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:matchup/feature/result/controller/result_controller.dart';
import 'package:matchup/product/utils/box_decoration.dart';
import 'package:matchup/product/utils/text_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../core/base/model/words_model.dart';
import '../../../core/constants/themes/colors.dart';
import '../../../product/widget/levelUp.dart';

class ResultScreen extends GetView<ResultController>  {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: UIBoxDecoration.background(),
      child: Stack(
        children: [
          Scaffold(
            appBar:buildAppBar(context),
            backgroundColor: Colors.transparent,
            body: Column(
              children: [
                Expanded(flex: 3,child: score(context)),
                Expanded(flex: 5,child: Stack(
                  children:[
                    Container(
                      margin: context.paddingNormal,
                      decoration: BoxDecoration(
                        color: ColorHelper.PASTEL_BLUE,
                        borderRadius: BorderRadius.circular(20.sp),
                        border: Border.all(
                          color: ColorHelper.JANE_PURPLE,
                          width: 3
                        ),
                      ),
                      child: Column(
                        children: [
                          Expanded(child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(child: buildColumn(context:context,title: LocaleKeys.appConstant_true.tr, list:controller.trueList,images: AppImages.trueIcon)),
                              Expanded(child: buildColumn(context:context,title: LocaleKeys.appConstant_false.tr, list:controller.falseList,images: AppImages.falseIcon,circleColor: ColorHelper.STRAWBERRY_SOAP,
                                circleColor2: ColorHelper.CRANBERRY_JAM,)),
                            ],
                          )),
                        ],
                      ),

                    ),
                  ],
                )),
              ],
            ),
          ),
          Obx(() => controller.isLevelUp.value? LevelUp():SizedBox(),),
        ],
      )
    );
  }

  Column buildColumn({
    required BuildContext context,
    required String title,
    Color? circleColor,
    Color? circleColor2,
    required List<Words?>? list,
    required String images,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(flex: 3,child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: context.dynamicHeight(5),
              width: context.dynamicWidht(10),
              alignment: Alignment.center,
              decoration:UIBoxDecoration.circleShadow(
                color: circleColor,
                color2: circleColor2
              ),
              child: Text("${list?.length??0}",style: UiTextStyles.bold(fontSize: 18.sp),),
            ),
            Container(
              width: context.dynamicWidht(30),
              height: context.dynamicHeight(6),
              alignment: Alignment.center,
              decoration: UIBoxDecoration.trueFalse(),
              child: Text(title,style: UiTextStyles.bold(),),
            )
          ],
        )),
        Expanded(flex: 7,child: ListView.builder(
          itemCount: list?.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
                padding: context.paddingLow,
                margin: context.paddingLow,
                decoration: BoxDecoration(
                    color: ColorHelper.WONDROUS_WISTERIA,
                    borderRadius: BorderRadius.circular(15.sp)
                ),
                child: Row(
                  children: [
                    Image.asset(images,width: context.dynamicWidht(10),),
                    context.sizedBoxlow,
                    Expanded(child: Text(list?[index].sourceValue??"",style: UiTextStyles.normal(),))
                  ],
                )
            );
          },
        )),
      ],
    );
  }


  ///Appbar
  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      leading: InkWell(
        onTap: () {
          Get.close(2);
        },
        child: Image.asset(AppImages.cancelIcon,scale: 1.5,)
      ),
    );
  }

  ///Score
  Container score(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(child:  Image.asset(AppImages.levelCrown,),),
          Container(
            margin: context.paddingNormal,
            decoration: BoxDecoration(
              color: ColorHelper.PASTEL_BLUE,
              borderRadius: BorderRadius.circular(20.sp),
              border: Border.all(
                color: ColorHelper.JANE_PURPLE,
                width: 3,
              ),
            ),
            child:Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                        width: context.dynamicWidht(40),
                        alignment: Alignment.centerLeft,
                        child:Text(LocaleKeys.appConstant_score.tr,style: UiTextStyles.bold(fontSize: 18.sp),)
                    ),
                    Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Container(
                            width: context.dynamicWidht(30),
                            height: context.dynamicHeight(5),
                            margin: context.paddingNormal,
                            alignment: Alignment.center,
                            decoration:UIBoxDecoration.gameItem(
                              color1: ColorHelper.NIGHT_SNOW,
                              color2: ColorHelper.NIGHT_SNOW,
                            ),
                            child: Obx(()=>Text(controller.score.value.toString(),style: UiTextStyles.bold(fontSize: 18.sp),),)
                        ),
                        Image.asset(AppImages.medalIcons,height: context.dynamicHeight(5)),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                        width: context.dynamicWidht(40),
                        alignment: Alignment.centerLeft,
                        child:Text(LocaleKeys.appConstant_best_score.tr,style: UiTextStyles.bold(fontSize: 18.sp),)
                    ),
                    Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Container(
                            width: context.dynamicWidht(30),
                            height: context.dynamicHeight(5),
                            margin: context.paddingNormal,
                            alignment: Alignment.center,
                            decoration:UIBoxDecoration.gameItem(
                              color1: ColorHelper.NIGHT_SNOW,
                              color2: ColorHelper.NIGHT_SNOW,
                            ),
                            child: Obx(()=>Text("${SettingsService.instance.bestScore.value}",style: UiTextStyles.bold(fontSize: 18.sp),),)
                        ),
                        Image.asset(AppImages.bestIcons,height: context.dynamicHeight(5)),
                      ],
                    ),
                  ],
                ),

              ],
            ),
          )
        ],
      ),
    );
  }

  Container scoreContainer(BuildContext context) {
    return Container(
      height: context.dynamicHeight(8),
      width: context.dynamicWidht(65),
      alignment: Alignment.center,
      decoration: UIBoxDecoration.gameItem(
        color1: ColorHelper.WONDROUS_WISTERIA,
        color2: ColorHelper.WONDROUS_WISTERIA,
      ),
      child: Text(LocaleKeys.appConstant_score.tr,style: UiTextStyles.bold(fontSize: 22.sp),),
    );
  }

}
class MyClipper extends CustomClipper<Path> {
  @override

  Path getClip(Size size) {
    var path = Path();

    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width,0.0);
    path.lineTo(8*size.width/12, 0.0);
    path.arcToPoint( Offset(size.width/12*4, 0),radius: Radius.circular(0.1));
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}

