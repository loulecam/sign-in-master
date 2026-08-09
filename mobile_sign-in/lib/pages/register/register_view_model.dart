import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/components/organisms/camera/camera_view_model.dart';
import 'package:mobile_sign_in/model/class/person.dart';
import 'package:mobile_sign_in/model/mvvm/view_events/pop_route_event.dart';
import 'package:mobile_sign_in/model/mvvm/view_model.dart';
import 'package:mobile_sign_in/repositories/face/face_detection_repository.dart';
import 'package:mobile_sign_in/services/database_service.dart';
import 'package:mobile_sign_in/services/face_service.dart';

class RegisterViewModel extends EventViewModel {
  GetIt getIt = GetIt.instance;
  FaceData? faceData = null;
  FaceData? latestFace = null;

  late FaceService faceService;
  late DatabaseService databaseService;
  late CameraWidgetController controller;

  RegisterViewModel(this.controller, {FaceService? faceService, DatabaseService? databaseService}) {
    this.faceService = faceService ?? getIt.get<FaceService>();
    this.databaseService = databaseService ?? getIt.get<DatabaseService>();
    init();
  }

  Future<void> init() async {
    // // Wait 5 seconds
    // await Future.delayed(Duration(seconds: 5));
    // FaceData faceData = await controller.getFace();
    // print(faceData);
    // await Future.delayed(Duration(seconds: 5));
  }

  Future<void> click() async {
    if (faceData == null) {
      faceData = await controller.getFace();
      Person person =
          Person("test", faceService.getFaceRecognitionData(faceData!.image).map((e) => e as double).toList());
      await databaseService.registerPerson(person);
      notify(PopRouteEvent());
    } 
  }
}
