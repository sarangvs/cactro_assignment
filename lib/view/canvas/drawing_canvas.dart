import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interactive_photo_canvas/controllers/canvas_controller.dart';
import 'package:signature/signature.dart';

class DrawingCanvas extends StatelessWidget {
  final String photoPath;

  const DrawingCanvas({super.key, required this.photoPath});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CanvasController>(
      builder: (controller) {
        return GestureDetector(
          onTap:
              () => controller.deselectSticker(), // Tap background to deselect
          child: RepaintBoundary(
            key: controller.canvasKey,
            child: Stack(
              children: [
                Image.file(
                  File(photoPath),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
                ...controller.stickers.map(
                  (sticker) => Positioned(
                    left: sticker.offset.dx,
                    top: sticker.offset.dy,
                    child: GestureDetector(
                      onTap: () => controller.selectSticker(sticker),
                      onPanUpdate:
                          (details) =>
                              controller.moveSticker(sticker, details.delta),
                      child: Container(
                        decoration: BoxDecoration(
                          border:
                              controller.selectedSticker == sticker
                                  ? Border.all(color: Colors.blue, width: 2)
                                  : null,
                        ),
                        child: Image.asset(
                          sticker.assetPath,
                          width: 60,
                          height: 60,
                        ),
                      ),
                    ),
                  ),
                ),
                Signature(
                  controller: controller.signatureController,
                  backgroundColor: Colors.transparent,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
