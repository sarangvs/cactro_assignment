import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:interactive_photo_canvas/models/sticker_model.dart';
import 'package:signature/signature.dart';

class CanvasController extends GetxController {
  final signatureController = SignatureController();
  final GlobalKey canvasKey = GlobalKey();

  List<StickerModel> stickers = [];
  StickerModel? selectedSticker;
  void addSticker(String assetPath, BuildContext context) {
    final size = MediaQuery.of(context).size;
    final random = Random();

    final dx = random.nextDouble() * (size.width - 80); // leave margin
    final dy = random.nextDouble() * (size.height - 200);

    stickers.add(StickerModel(assetPath: assetPath, offset: Offset(dx, dy)));
    update();
  }

  void moveSticker(StickerModel sticker, Offset delta) {
    if (selectedSticker == sticker) {
      sticker.offset += delta;
      update();
    }
  }

  void selectSticker(StickerModel sticker) {
    selectedSticker = sticker;
    update();
  }

  void deselectSticker() {
    selectedSticker = null;
    update();
  }

  @override
  void onClose() {
    signatureController.dispose();
    super.onClose();
  }

  Future<void> exportImage() async {
    final boundary =
        canvasKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage();
    final byteData = await image.toByteData(format: ImageByteFormat.png);
    final pngBytes = byteData!.buffer.asUint8List();

    final result = await ImageGallerySaverPlus.saveImage(pngBytes);
    Get.snackbar("Success", "Image saved to gallery");
  }
}
