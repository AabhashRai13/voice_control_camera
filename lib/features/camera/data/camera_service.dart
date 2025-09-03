import 'dart:async';
import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;

  CameraController? get controller => _controller;

  Future<void> initialize() async {
    final cams = await availableCameras();
    final back = cams.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => cams.first,
    );
    _controller = CameraController(
      back,
      ResolutionPreset.high,
      enableAudio: false, // critical: frees the mic for ASR
    );
    await _controller!.initialize();
  }

  Future<void> dispose() async {
    await _controller?.dispose();
  }

  Future<void> startRecording() async {
    final c = _controller;
    if (c == null || c.value.isRecordingVideo) return;
    await c.startVideoRecording();
  }

  Future<String?> stopRecording() async {
    final c = _controller;
    if (c == null || !c.value.isRecordingVideo) return null;
    final file = await c.stopVideoRecording();
    return file.path;
  }
}
