import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mobile_sign_in/components/atoms/rounded_container.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera_view_model.dart';
import 'package:mobile_sign_in/model/mvvm/widget_event_observer.dart';
import 'package:mobile_sign_in/pages/authenticate/authenticate_view_model.dart';

class AuthenticateView extends StatefulWidget {
  static String route = '/authenticate';

  const AuthenticateView({super.key});

  @override
  State<AuthenticateView> createState() => _AuthenticateViewState();
}

class _AuthenticateViewState extends WidgetEventObserver<AuthenticateView> {
  CameraWidgetController controller = CameraWidgetController();
  late AuthenticateViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = AuthenticateViewModel(controller);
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
                    Expanded(
                      child: RoundedContainer(child: Text("Montrez votre visage pour vous authentifier", style: Theme.of(context).textTheme.bodyLarge
                      ,)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
