import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:lottie/lottie.dart';
import 'package:matchup/core/constants/image/images.dart';
import 'package:matchup/core/constants/themes/colors.dart';
import 'package:matchup/core/extension/context_extension.dart';
import 'package:matchup/core/init/lang/locales.g.dart';
import 'package:matchup/core/init/revenueCat/revenueCat.dart';
import 'package:matchup/product/utils/box_decoration.dart';
import 'package:matchup/product/utils/text_styles.dart';
import 'package:purchases_flutter/models/package_wrapper.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../core/constants/app/app_constants.dart';
import '../../../core/constants/lotties/lotties.dart';
import '../../../product/utils/launchUrl.dart';
import '../controller/paywall_controller.dart';
class PaywallScreen extends GetView<PaywallController>  {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
        decoration: UIBoxDecoration.background().copyWith(image: DecorationImage(
            image: AssetImage(AppImages.paywallBackground),
            fit: BoxFit.cover
        )),
        child:  Stack(
          children: [
            Scaffold(
              appBar: buildAppBar(context),
              backgroundColor: Colors.transparent,
              body: Column(
                children: [

                  Expanded(flex: 5, child: sizedBoxCloud(context)),
                  Expanded(flex: 3, child: containerInfo()),
                  Expanded(flex: 4, child:Obx(() => controller.isLoading.value ? CupertinoActivityIndicator(radius: 15.sp,) :columnButtons(context))),
                  Expanded(flex: 2,child: Row(
                    children: [
                      buildExpanded(
                          title: LocaleKeys.paywall_termOfUse.tr,
                          callback: ()=>launchUrls(ApplicationConstants.termOfUseUrl)
                      ),
                      buildExpanded(
                          title: LocaleKeys.paywall_privacyTerms.tr,
                          callback: ()=>launchUrls(ApplicationConstants.privacyTermsUrl)
                      ),
                      buildExpanded(
                          title: LocaleKeys.paywall_restorePurchase.tr,
                          callback: ()async{
                            controller.purchaseLoading.value = true;
                            await RevenueCatHelper.instance.restorePurchase().then((value) {
                              if(value == true)
                              {
                                Get.back();
                                showSnackbar(true);
                              }
                              else
                              {
                                showSnackbar(false);
                              }
                            });
                            controller.purchaseLoading.value = false;
                          }
                      ),
                    ],
                  ),),
                ],
              ),
            ),
            Obx(() => controller.purchaseLoading.value ?Container(
              height: context.dynamicHeight(140),
              width: context.dynamicWidht(100),
              alignment: Alignment.center,
              color: Colors.black.withOpacity(0.5),
              child: CupertinoActivityIndicator(
                color: Colors.white,
                radius: 15.sp,
              ),
            ):SizedBox())
          ],
        )
    );
  }

  Expanded buildExpanded({required String title,Callback? callback}) {
    return Expanded(
        child: GestureDetector(
          onTap: callback,
          child: Center(
            child: Text(
              title,
              style: UiTextStyles.normal(),
              textAlign: TextAlign.center,
            ),
          ),
        ));
  }



  AppBar buildAppBar(BuildContext context) {
    return AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading:InkWell(
            onTap: Get.back,
            child: Padding(
              padding: context.paddingLow,
              child: Image.asset(AppImages.cancelIcon),
            ),
          )
        );
  }

  SizedBox sizedBoxCloud(BuildContext context) {
    return SizedBox(
      width: context.dynamicWidht(50),
      child: Stack(
        children: [
          Container(
            margin: context.paddingLow,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white,width: 2)
            ),
            child: LottieBuilder.asset(AppLotties.crown,),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset(AppImages.cloud),
          )
        ],
      ),
    );
  }

  Container containerInfo() {
    return Container(
      alignment: Alignment.center,
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(LocaleKeys.paywall_description.tr,style: UiTextStyles.bold(),textAlign: TextAlign.center,),
          Text(LocaleKeys.paywall_shortDescription.tr,style: UiTextStyles.bold(fontSize: 18.sp),textAlign: TextAlign.center,),
        ],
      ),
    );
  }

  Column columnButtons(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        containerButton(
            package:RevenueCatHelper.instance.offerings?.current?.monthly,
            context:context,title: "${LocaleKeys.paywall_monthly.tr} / ${RevenueCatHelper.instance.offerings?.current?.monthly?.storeProduct.priceString}"
        ),
        containerButton(
          package:RevenueCatHelper.instance.offerings?.current?.annual,
            title: "${LocaleKeys.paywall_annual.tr} / ${RevenueCatHelper.instance.offerings?.current?.annual?.storeProduct.priceString}",
            context:context,color:ColorHelper.ORANGE_POP,color2: ColorHelper.ORANGE_BELL_PEPPER),
      ],
    );
  }

  InkWell containerButton({required BuildContext context,Package? package,Color? color ,Color? color2,String? title}) {
    return InkWell(
      onTap: ()async{
        controller.purchaseLoading.value =true;
        if(package != null) {
         await RevenueCatHelper.instance.makeAPurchase(package).then((value){
           if(value == true)
             {
               Get.back();
               showSnackbar(true);
             }
           else if (value == false)
             {
               showSnackbar(false);
             }

         });
        }
        controller.purchaseLoading.value = false;
      },
      child: Container(
        width: context.dynamicWidht(50),
        height: context.dynamicHeight(8),
        alignment: Alignment.center,
        decoration: UIBoxDecoration.paywallButton(color: color,color2: color2),
        child: Text(title??"",style: UiTextStyles.bold(),),
      ),
    );
  }

  SnackbarController showSnackbar(bool value) {
    return Get.showSnackbar(GetSnackBar(
      backgroundColor: value ? ColorHelper.GARNISH:ColorHelper.CHE_GUEVARA_RED,
      duration: Duration(seconds: 2),
      title: LocaleKeys.paywall_dialogTitle.tr,
      message: value?LocaleKeys.paywall_dialogTrue.tr:LocaleKeys.paywall_dialogFalse.tr,
    ));
  }


}
