import 'package:sociogram/app/modules/editpictre_screen/controllers/editpictre_screen_controller.dart';
import 'package:get/get.dart';

class EditpictreScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditpictreScreenController>(
      () => EditpictreScreenController(),
    );
  }
}
