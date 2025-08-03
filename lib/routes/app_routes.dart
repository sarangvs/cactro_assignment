import 'package:get/get.dart';
import 'package:interactive_photo_canvas/bindings/canvas_binding.dart';
import 'package:interactive_photo_canvas/controllers/canvas_controller.dart';
import 'package:interactive_photo_canvas/view/canvas/canvas_view.dart';

import '../view/camera/camera_view.dart';

class AppRoutes {
  static const camera = '/';
  static const canvas = '/canvas';

  static final routes = [
    GetPage(
      name: camera,
      page: () => CameraView(),
      binding: BindingsBuilder(() => Get.put(CanvasController())),
    ),
    GetPage(name: canvas, page: () => CanvasView(), binding: CanvasBinding()),
  ];
}
