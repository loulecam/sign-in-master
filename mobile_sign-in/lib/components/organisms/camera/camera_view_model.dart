import 'dart:async';

import 'package:camera/camera.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/model/mvvm/view_model.dart';
import 'package:mobile_sign_in/repositories/face/face_detection_repository.dart';
import 'package:mobile_sign_in/services/face_service.dart';

class CameraViewModel extends EventViewModel {
  final GetIt getIt = GetIt.instance;
  CameraController? cameraController;
  List<Function> readyListeners = [];
  bool disposed = false;

  late FaceService faceService;

  CameraViewModel({FaceService? faceService}) {
    this.faceService = faceService ?? getIt.get<FaceService>();
    init();
  }

  Future<void> init() async {
    List<CameraDescription> cameras = await availableCameras();
    final CameraController cameraController = CameraController(
      cameras[0],
      ResolutionPreset.low,
    );
    await cameraController.initialize();
    this.cameraController = cameraController;
    readyListeners.forEach((listener) {
      listener();
    });
    notify();
  }

  void dispose() {
    disposed = true;
    notify();
    cameraController!.dispose();
  }

  void addReadyListener(Function listener) {
    readyListeners.add(listener);
  }
}

class CameraWidgetController {
  CameraViewModel? viewModel;

  List<Function> readyListeners = [];

  void setCameraViewModel(CameraViewModel viewModel) {
    this.viewModel = viewModel;
    this.viewModel!.addReadyListener(() {
      readyListeners.forEach((listener) {
        listener();
      });
    });
  }

  void dispose() {
    viewModel!.dispose();
  }

  Future<FaceData> getFace() async {
    Completer<FaceData> completer = Completer();
    viewModel!.cameraController!.startImageStream((image) async {
      FaceData? faceData = await viewModel!.faceService.findFace(image);
      if (faceData != null && !completer.isCompleted) {
        viewModel!.cameraController!.stopImageStream();
        completer.complete(faceData);
      }
    });
    return completer.future;
  }

  void addReadyListener(Function listener) {
    readyListeners.add(listener);
  }
}

class CameraFace {}
