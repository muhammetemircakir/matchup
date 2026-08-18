import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:matchup/core/constants/image/images.dart';
import 'package:matchup/core/constants/language/languages.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/core/init/settingsService/settings_service.dart';
import 'package:matchup/feature/settings/controller/settings_controller.dart';
import 'package:matchup/product/utils/box_decoration.dart';
import 'package:matchup/product/utils/text_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../product/widget/switch_gesture.dart';

class SettingsScreen extends GetView<SettingsController>  {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: UIBoxDecoration.background(),
      child: Scaffold(
        appBar:buildAppBar(context),
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Expanded(flex: 1,child: Container(alignment: Alignment.center,child: Text(LocaleKeys.settings_title.tr,style: UiTextStyles.primary(fontSize: 24.sp),),)),
            Expanded(
                flex: 10,
                child: Container(
                  margin: context.paddingMedium,
                  padding: context.paddingMedium,
                  decoration: BoxDecoration(
                    color:Colors.white.withOpacity(0.2),
                    border: Border.all(
                      color: ColorHelper.JANE_PURPLE,
                      width: context.dynamicWidht(1),
                    ),
                    borderRadius: BorderRadius.circular(20.sp)
                  ),
                  child: Column(
                    children: [
                      Expanded(child: Column(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            height: context.dynamicHeight(8),
                            child:Text(LocaleKeys.settings_soundAndVibration.tr,style: UiTextStyles.bold(fontSize: 18.sp),),
                          ),
                          buildRow(
                            context:context,
                            title: LocaleKeys.settings_sounds.tr,
                            image: AppImages.soundOn,
                            image2: AppImages.soundOff,
                            isSound: true,
                            func: SettingsService.instance.changeSound,
                            value: SettingsService.instance.sounds,
                          ),
                          buildRow(
                            context:context,
                            title:  LocaleKeys.settings_music.tr,
                            image: AppImages.musicOn,
                            image2: AppImages.musicOff,
                            isSound: true,
                            func: SettingsService.instance.changeMusic,
                            value: SettingsService.instance.music,
                          ),
                          buildRow(
                              context:context,
                              title:  LocaleKeys.settings_vibration.tr,
                              image: AppImages.vibrationOn,
                              image2: AppImages.vibrationOff,
                              isSound: false,
                              func: SettingsService.instance.changeVibration,
                              value: SettingsService.instance.vibration
                          )
                        ],
                      ),),
                      Expanded(child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            child:Text(LocaleKeys.settings_selectLanguage.tr,style: UiTextStyles.bold(fontSize: 18.sp),),
                          ),
                          Stack(
                            children: [
                              Container(
                                height: context.dynamicHeight(6),
                                width: context.dynamicWidht(100),
                                padding: context.paddingMediumHorizontal,
                                decoration: BoxDecoration(
                                    color: ColorHelper.BLUE_JAY.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(15.sp)
                                ),
                                alignment: Alignment.centerLeft,
                                child: Text(LocaleKeys.settings_sourceLanguage.tr,style: UiTextStyles.bold(fontSize: 14.sp),),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: ColorHelper.BORAGE_BLUE,
                                    borderRadius: BorderRadius.circular(15.sp)
                                  ),
                                  width: context.dynamicWidht(30),
                                  alignment: Alignment.center,
                                  child: Obx(() => DropdownButton<String>(
                                      value: SettingsService.instance.sourceLanguage.value,
                                      style: UiTextStyles.normal(),
                                      iconEnabledColor: Colors.white,
                                      dropdownColor: ColorHelper.BORAGE_BLUE,
                                      items: Languages.languagesList.map((option) {
                                        return DropdownMenuItem<String>(
                                          value: option.code,
                                          child: Text(option.label,style: TextStyle(fontSize: 14.sp),),
                                        );
                                      }).toList(),
                                      onChanged: (value)async{
                                        await SettingsService.instance.changeSourceLanguage(value: value);
                                      }),),
                                ),
                              )
                            ],
                          ),
                          Stack(
                            children: [
                              Container(
                                height: context.dynamicHeight(6),
                                width: context.dynamicWidht(100),
                                padding: context.paddingMediumHorizontal,
                                decoration: BoxDecoration(
                                    color: ColorHelper.BLUE_JAY.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(15.sp)
                                ),
                                alignment: Alignment.centerLeft,
                                child: Text(LocaleKeys.settings_targetLanguage.tr,style: UiTextStyles.bold(fontSize: 14.sp),),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: ColorHelper.BORAGE_BLUE,
                                    borderRadius: BorderRadius.circular(15.sp)
                                  ),
                                  width: context.dynamicWidht(30),
                                  alignment: Alignment.center,
                                  child: Obx(() => DropdownButton<String>(
                                      value: SettingsService.instance.targetLanguage.value,
                                      style: UiTextStyles.normal(),
                                      iconEnabledColor: Colors.white,
                                      dropdownColor: ColorHelper.BORAGE_BLUE,
                                      items: Languages.languagesList.map((option) {
                                        return DropdownMenuItem<String>(
                                          value: option.code,
                                          child: Text(option.label,style: TextStyle(fontSize: 14.sp),),
                                        );
                                      }).toList(),
                                      onChanged: (value)async{
                                        await SettingsService.instance.changeTargetLanguage(value: value);
                                      }),),
                                ),
                              )
                            ],
                          ),

                        ],
                      ),),
                    ],
                  )
                )
            ),
          ],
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

    );
  }

  Container buildRow({required BuildContext context,required var func,required String title,required String image ,required String image2,required bool isSound,required RxBool value })
  {
    return Container(
      padding: context.paddingLow,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(child: Row(
            children: [
              Obx(() => Image.asset(value.value?image:image2,color: Colors.white,height:context.dynamicHeight(4),),),
              Padding(
                padding: context.paddingLowHorizontal,
                child: Text(title,style: UiTextStyles.bold(shadow: true,fontSize: 14.sp),),
              ),
            ],
          ),),
          Expanded(child: SwitchGesture(
            value: value,
            isSounds: isSound,
            func:func ,
            color: ColorHelper.NIGHT_SNOW,
          ),),
        ],
      ),
    );
  }


}
