import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interactive_photo_canvas/routes/app_routes.dart';

class CameraView extends StatefulWidget {
  const CameraView({super.key});

  @override
  _CameraViewState createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  late CameraController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    _controller = CameraController(cameras[0], ResolutionPreset.medium);
    await _controller.initialize();
    setState(() => _isInitialized = true);
  }

  Future<void> capturePhoto() async {
    final image = await _controller.takePicture();

    Get.toNamed(AppRoutes.canvas, arguments: image.path);
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Material(
        child: const Center(
          child: SizedBox(
            width: 60,
            height: 60,
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Camera Preview takes most of the screen
            Expanded(child: CameraPreview(_controller)),

            // Capture Button
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: IconButton(
                icon: Icon(Icons.camera_alt, size: 40),
                onPressed: capturePhoto,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
