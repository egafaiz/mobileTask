import 'package:get/get.dart';
import 'package:xxiapp/app/modules/theater/controllers/theater_controller.dart';

class TheaterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TheaterController>(
      () => TheaterController(),
    );
  }
}
