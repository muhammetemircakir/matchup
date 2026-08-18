import 'package:get/get.dart';
import '../controller/result_controller.dart';

class ResultBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ResultController());
  }
}
