import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interactive_photo_canvas/controllers/canvas_controller.dart';
import 'package:interactive_photo_canvas/view/canvas/drawing_canvas.dart';
import 'package:interactive_photo_canvas/view/canvas/widget/sticker_pallet.dart';

class CanvasView extends GetView<CanvasController> {
  const CanvasView({super.key});

  @override
  Widget build(BuildContext context) {
    final photoPath = Get.arguments;
    return Scaffold(
      appBar: AppBar(title: Text("Edit Photo")),
      body: Column(
        children: [
          Expanded(child: DrawingCanvas(photoPath: photoPath)),
          StickerPalette(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: controller.exportImage,
                child: Text("Export"),
              ),
              ElevatedButton(
                onPressed: () => Get.back(),
                child: Text("Discard"),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
