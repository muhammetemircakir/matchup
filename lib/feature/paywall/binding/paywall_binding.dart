import 'package:get/get.dart';
import 'package:matchup/feature/paywall/controller/paywall_controller.dart';

class PaywallBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PaywallController());
  }
}
