
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'dart:io';

class IdCameraScreen extends StatefulWidget {
  const IdCameraScreen({super.key});

  @override
  State<IdCameraScreen> createState() => _IdCameraScreenState();
}

class _IdCameraScreenState extends State<IdCameraScreen> {
  CameraController? _controller;
  bool _isCameraReady = false;
  String? _errorMessage;
  XFile? _capturedImage;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();

      if (cameras.isEmpty) {
        throw Exception('No camera found on this device.');
      }

      final camera = cameras.firstWhere(
            (camera) =>
        camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      final controller = CameraController(
        camera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await controller.initialize();

      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _isCameraReady = true;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Unable to open camera: $e';
      });
    }
  }

  Future<void> _takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      return;
    }

    try {
      final image = await _controller!.takePicture();

      if (!mounted) return;

      setState(() {
        _capturedImage = image;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Capture failed: $e')),
      );
    }
  }

  Future<void> _usePhoto() async {
    final image = _capturedImage;
    final controller = _controller;

    _controller = null;

    await controller?.dispose();

    if (!mounted) return;

    Navigator.pop(context, image);
  }




  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Scan ID Document'),
      ),
      body: _errorMessage != null
          ? Center(
        child: Text(
          _errorMessage!,
          style: const TextStyle(color: Colors.white),
        ),
      )
          : !_isCameraReady
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Expanded(
            child: _capturedImage == null
                ? CameraPreview(_controller!)
                : Image.file(
              File(_capturedImage!.path),
              fit: BoxFit.contain,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: _capturedImage == null
                ? ElevatedButton.icon(
              onPressed: _takePicture,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Capture ID'),
            )
                : Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _capturedImage = null;
                    });
                  },
                  child: const Text('Retake'),
                ),
                ElevatedButton(
                  onPressed: _usePhoto,
                  child: const Text('Use Photo'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
