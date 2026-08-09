import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mobile_sign_in/components/atoms/rounded_container.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera_view_model.dart';
import 'package:mobile_sign_in/model/mvvm/widget_event_observer.dart';
import 'package:mobile_sign_in/pages/register/register_view_model.dart';

class RegisterView extends StatefulWidget {
  static String route = '/register';

  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends WidgetEventObserver<RegisterView> {
  CameraWidgetController controller = CameraWidgetController();
  late RegisterViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = RegisterViewModel(controller);
    viewModel.subscribe(this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(children: [
          Column(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: CameraWidget(controller: controller),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: RoundedContainer(child: Text("Commencez par prendre une photo de vous", style: Theme.of(context).textTheme.bodyLarge,))),
                  ],
                ),
                Spacer(),
                ElevatedButton(onPressed: viewModel.click, child: Text("Prendre la photo"))
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
