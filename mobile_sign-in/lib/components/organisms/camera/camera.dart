import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mobile_sign_in/components/atoms/colors.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera_view_model.dart';
import 'package:mobile_sign_in/model/mvvm/widget_event_observer.dart';

class CameraWidget extends StatefulWidget {
  final CameraWidgetController controller;

  const CameraWidget({super.key, required this.controller});

  @override
  State<CameraWidget> createState() => _CameraWidgetState();
}

class _CameraWidgetState extends WidgetEventObserver<CameraWidget> {
  CameraViewModel viewModel = CameraViewModel();

  @override
  void initState() {
    super.initState();
    widget.controller.setCameraViewModel(viewModel);
    viewModel.subscribe(this);
  }

  @override
  Widget build(BuildContext context) {
    return viewModel.disposed || viewModel.cameraController == null
        ? Center(child: const CircularProgressIndicator())
        : Scaffold(
            body: Container(
              color: SignInColors.blue,
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: CameraPreview(viewModel.cameraController!)));
  }
}
