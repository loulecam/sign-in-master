import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera_view_model.dart';
import 'package:mobile_sign_in/model/class/person.dart';
import 'package:mobile_sign_in/model/mvvm/view_events/pop_route_event.dart';
import 'package:mobile_sign_in/model/mvvm/view_model.dart';
import 'package:mobile_sign_in/repositories/face/face_detection_repository.dart';
import 'package:mobile_sign_in/services/authenticated_service.dart';
import 'package:mobile_sign_in/services/database_service.dart';
import 'package:mobile_sign_in/services/face_service.dart';

class AuthenticateViewModel extends EventViewModel {
  GetIt getIt = GetIt.instance;
  FaceData? faceData = null;
  FaceData? latestFace = null;

  late FaceService faceService;
  late DatabaseService databaseService;
  late CameraWidgetController controller;
  late AuthenticatedService authenticatedService;

  AuthenticateViewModel(this.controller, {FaceService? faceService, DatabaseService? databaseService, AuthenticatedService? authenticatedService}) {
    this.faceService = faceService ?? getIt.get<FaceService>();
    this.databaseService = databaseService ?? getIt.get<DatabaseService>();
    this.authenticatedService = authenticatedService ?? getIt.get<AuthenticatedService>();
    init();
  }

  Future<void> init() async {
    controller.addReadyListener(() async {
      print("Camera ready");
      print("AuthenticateViewModel init");
      bool authenticated = false;
      Person? person = await databaseService.getRegisteredPerson();
      if (person == null) {
        notify(PopRouteEvent());
      } else {
        while (authenticated == false) {
          faceData = await controller.getFace();
          List<double> newFaceData =
              faceService.getFaceRecognitionData(faceData!.image).map((e) => e as double).toList();
          final data = faceService.compareData(person.biometricData, newFaceData);
          if (data) {
            authenticated = true;
            authenticatedService.setAuthenticated();
            notify(PopRouteEvent());
            controller.dispose();
          }
        }
      }
    });
  }
}
