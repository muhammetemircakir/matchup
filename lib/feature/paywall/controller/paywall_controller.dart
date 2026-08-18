import 'package:get/get.dart';
import 'package:matchup/core/init/revenueCat/revenueCat.dart';

class PaywallController extends GetxController{

   RxBool isLoading = RxBool(false);
   RxBool purchaseLoading = RxBool(false);

  @override
  void onInit() async{
      isLoading.value = true;
      await RevenueCatHelper.instance.getOffering();
      isLoading.value = false;
    super.onInit();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

}