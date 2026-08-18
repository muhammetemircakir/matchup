import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:matchup/core/constants/image/images.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/extension/localization_extension.dart';
import 'package:matchup/core/extension/string_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:matchup/product/utils/box_decoration.dart';
import 'package:matchup/product/utils/text_styles.dart';
import 'package:matchup/product/widget/level_container.dart';
import 'package:matchup/product/widget/settingsDialog.dart';
import 'package:matchup/product/widget/timer_container.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../core/constants/lotties/lotties.dart';
import '../controller/game_controller.dart';

class GameScreen extends GetView<GameController>  {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: UIBoxDecoration.background(),
      child: Scaffold(
        appBar:buildAppBar(context),
        backgroundColor: Colors.transparent,
        body: Container(
          alignment: Alignment.center,
          child: Column(
            children: [
              context.sizedBoxlow,
              //ElevatedButton(onPressed:controller.goToResultScreen , child: Text("gsa")),
              Expanded(flex: 2,child:  scoreContainer(context)),
              Expanded(flex: 2,child: timerRow(context)),
              Expanded(flex: 11, child: questionsAndTargetsContainer(context)),
              Expanded(flex: 8, child: answersContainer(context)),
            ],
          ),
        ),
      ),
    );
  }


  ///Appbar
  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      leading: InkWell(
        onTap: Get.back,
        child: Image.asset(AppImages.backIcon,height: context.dynamicHeight(5),),
      ),
      actions: [
        InkWell(
          onTap: ()async{
            controller.pauseOrResumeTimer();
            await showDialog<void>(
            context: context,
            barrierDismissible: false,
            builder: (context) {
              return const SettingsDialog();
            }).then((value){
              controller.pauseOrResumeTimer();
            });
          },
          child: Image.asset(AppImages.settingIcons,height: context.dynamicHeight(5),),
        ),
      ],
      centerTitle:true,
      title:  Obx(()=>LevelContainer(size: 14,childSize: 9.5,title: "${SettingsService.instance.level.value}")),
    );
  }


  ///Score
  Container scoreContainer(BuildContext context) {
    return Container(
      height: context.dynamicHeight(8),
      width: context.dynamicWidht(65),
      alignment: Alignment.center,
      decoration: UIBoxDecoration.gameItem(
        color1: ColorHelper.BLUE_JAY,
        color2: ColorHelper.BLUE_JAY,
      ),
      child: Row(
        children: [
          Expanded(child: Container(
              alignment: Alignment.center,
              child: Text(LocaleKeys.appConstant_score.tr,style: UiTextStyles.bold(shadow: true,fontSize: 18.sp),)
          )),
          Expanded(child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                width: context.dynamicWidht(25),
                height: context.dynamicHeight(3),
                margin: context.paddingNormal,
                alignment: Alignment.center,
                decoration:UIBoxDecoration.gameItem(),
                child: Obx(()=>Text(controller.score.value.toString(),style: UiTextStyles.normal(),),)
              ),
              Image.asset(AppImages.medalIcons,height: context.dynamicHeight(5)),
            ],
          )),
        ],
      ),
    );
  }

  ///Timer
  Row timerRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        LottieBuilder.asset(AppLotties.time,height: context.dynamicHeight(6.5),),
        context.sizedBoxMedium,
        Obx(() => TimerContainer(step: controller.secondsRemaining.value, stepLength: 60),),
      ],
    );
  }


  ///Question AND Target
  Container questionsAndTargetsContainer(BuildContext context) {
    return Container(
      margin: context.paddingLow,
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppImages.gameScreenTopBackground),fit: BoxFit.fill)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          buildRow(context,0),
          buildRow(context,1),
          buildRow(context,2),
          buildRow(context,3),
          buildRow(context,4),
        ],
      ),
    );
  }

  Row buildRow(BuildContext context,int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        questionContainer(context:context,index:index),
        dragTarget(context:context,index: index)
      ],
    );
  }

  SlideTransition questionContainer({required BuildContext context, required int index}) {
    return SlideTransition(
      position: controller.animationQuestions[index],
      child: Container(
        width: context.dynamicWidht(35),
        height: context.dynamicHeight(6.5),
        alignment: Alignment.center,
        decoration: UIBoxDecoration.gameItem(
          color1: ColorHelper.gameQuestionColor1[index][0],
          color2: ColorHelper.gameQuestionColor1[index][1],
        ),
        child: Row(
          children: [
            Container(
              padding: context.paddingLowHorizontal,
              alignment: Alignment.centerLeft,
              child:  Image.asset(
                "icon$index".toIconsPNG,
                opacity:const AlwaysStoppedAnimation(.6),

              ),

            ),
            Expanded(child: Obx(()=>Text(controller.questionList[index]?.sourceValue??"",style: UiTextStyles.normal(),))),
          ],
        ),
      ),
    );
  }

  SizedBox dragTarget({required BuildContext context,required int index }) {
    return SizedBox(
      height: context.dynamicHeight(6.5),
      child: DragTarget<int>(
        builder: (
            BuildContext context,
            List<dynamic> accepted,
            List<dynamic> rejected,
            ) {

          return targetContainer(context: context,index: index);
        },
        onAccept: (int data) async{
          await  controller.addDragList(listIndex: index, index: data);
        },
      ),
    );
  }

  SlideTransition targetContainer({required BuildContext context,required int index}) {
    return SlideTransition(
      position: controller.animationTargets[index],
      child: GestureDetector(
        onTap: (){
          controller.removeDragList(index);
        },
        onLongPress: (){
          controller.removeDragList(index);
        },
        onLongPressStart: (details){
         controller.removeDragList(index);
        },
        onVerticalDragStart: (details){
          controller.removeDragList(index);
        },
        onHorizontalDragStart: (details){
          controller.removeDragList(index);
        },
        child: Obx(()=>Container(
          width: context.dynamicWidht(35),
          height: context.dynamicHeight(6.5),
          alignment: Alignment.center,
          decoration: UIBoxDecoration.gameItem(
            color1: controller.dragList[index] != null?null:Colors.white,
            color2: controller.dragList[index] != null?null:Colors.white,
          ),
          child: controller.dragList[index] != null ? Text(controller.answerList[controller.dragList[index]!]?.targetValue??"",style: UiTextStyles.normal()):null,

        )),
      ),
    );
  }


  ///Answer
  Container answersContainer(BuildContext context) {
    return Container(
      margin: context.paddingLow,
      padding: context.paddingNormal,
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppImages.gameScreenBottomBackground),fit: BoxFit.fill)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              draggable(context:context,index: 0),
              draggable(context:context,index: 1)
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              draggable(context:context,index: 2),
              draggable(context:context,index: 3),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              draggable(context:context,index: 4),
            ],
          ),
        ],
      ),
    );
  }

  Draggable draggable ({required BuildContext context,required int index}){
    return  Draggable<int>(
      data:index,
      feedback: Obx(()=>controller.dragList.contains(index)? SizedBox(
        width: context.dynamicWidht(35),
        height: context.dynamicHeight(6.5),
      )
          :answerContainer(context:context,index: index),),
      childWhenDragging: SizedBox(
        width: context.dynamicWidht(35),
        height: context.dynamicHeight(6.5),
      ),
      child: Obx(()=>controller.dragList.contains(index)? SizedBox(
        width: context.dynamicWidht(35),
        height: context.dynamicHeight(6.5),
      ):answerContainer(context:context,index: index)),
    );
  }

  SlideTransition answerContainer({required BuildContext context,required int index}) {
    return SlideTransition(
      position: controller.animationAnswers[index],
      child: Container(
        width: context.dynamicWidht(35),
        height: context.dynamicHeight(6.5),
        alignment: Alignment.center,
        decoration: UIBoxDecoration.gameItem(),
        child:Obx(() => Text(controller.answerList[index].targetValue??"",style: UiTextStyles.normal())),
      ),
    );
  }

}
