import 'package:get/get.dart';
import 'package:interactive_photo_canvas/controllers/canvas_controller.dart';

class CanvasBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CanvasController());
  }
}
