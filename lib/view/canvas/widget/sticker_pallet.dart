import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interactive_photo_canvas/controllers/canvas_controller.dart';

class StickerPalette extends StatelessWidget {
  final stickers = List.generate(
    82,
    (index) => 'assets/stickers/Group ${index + 41}.png',
  );

  StickerPalette({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children:
            stickers
                .map(
                  (path) => GestureDetector(
                    onTap:
                        () => Get.find<CanvasController>().addSticker(
                          path,
                          context,
                        ),
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Image.asset(path, width: 60, height: 60),
                    ),
                  ),
                )
                .toList(),
      ),
    );
  }
}
