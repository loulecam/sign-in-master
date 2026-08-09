import 'package:mobile_sign_in/repositories/database/database_repository.dart';
import 'package:mobile_sign_in/repositories/face/face_detection_repository.dart';
import 'package:mobile_sign_in/repositories/face/face_recognition_repository.dart';
import 'package:mobile_sign_in/repositories/signature/signature_repository.dart';
import 'package:mobile_sign_in/services/authenticated_service.dart';
import 'package:mobile_sign_in/services/database_service.dart';
import 'package:mobile_sign_in/services/face_service.dart';
import 'package:mobile_sign_in/services/request_service.dart';
import 'package:mobile_sign_in/services/signature_service.dart';
import 'package:mobile_sign_in/transformers/example_transformer.dart';
import 'package:get_it/get_it.dart';

/// Provider for the transformers, the repositories and the services.
///
/// This class is responsible for initializing the objects and register them into the GetIt instance.
///
/// Every subclasses register their own transformers, repositories and services.
class Provider {
  final getIt = GetIt.instance;

  Provider() {
    initTransformers();
    initRepositories();
    initServices();
  }

  initTransformers() {
    getIt.registerSingleton<ExampleTransformer>(ExampleTransformer());
  }

  initRepositories() {
    getIt.registerSingleton<DatabaseRepository>(DatabaseRepository());
    getIt.registerSingleton<FaceDetectionRepository>(FaceDetectionRepository());
    getIt.registerSingleton<FaceRecognitionRepository>(FaceRecognitionRepository());
    getIt.registerSingleton<SignatureRepository>(SignatureRepository());
  }

  initServices() {
    getIt.registerSingleton<DatabaseService>(DatabaseService());
    getIt.registerSingleton<FaceService>(FaceService());
    getIt.registerSingleton<SignatureService>(SignatureService());
    getIt.registerSingleton<AuthenticatedService>(AuthenticatedService());
    getIt.registerSingleton<RequestService>(RequestService());
  }
}
