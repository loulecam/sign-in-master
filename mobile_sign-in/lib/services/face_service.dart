import 'package:camera/camera.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/repositories/face/face_detection_repository.dart';
import 'package:mobile_sign_in/repositories/face/face_recognition_repository.dart';
import 'package:image/image.dart' as imglib;

class FaceService {
  GetIt _getIt = GetIt.instance;
  late FaceDetectionRepository _faceDetectionRepository;
  late FaceRecognitionRepository _faceRecognitionRepository;

  FaceService({FaceDetectionRepository? faceRepository, FaceRecognitionRepository? faceRecognitionRepository}) {
    _faceDetectionRepository = faceRepository ?? _getIt.get<FaceDetectionRepository>();
    _faceRecognitionRepository = faceRecognitionRepository ?? _getIt.get<FaceRecognitionRepository>();
  }

  Future<FaceData?> findFace(CameraImage cameraImage) {
    return _faceDetectionRepository.getFaceData(cameraImage);
  }

  List<dynamic> getFaceRecognitionData(imglib.Image image) {
    return _faceRecognitionRepository.imageOutput(image);
  }

  bool compareFace(imglib.Image image1, imglib.Image image2) {
    print("Start comparing faces");
    List<dynamic> output = _faceRecognitionRepository.imageOutput(image1);
    print("First output : ${output.length}");
    List<dynamic> output2 = _faceRecognitionRepository.imageOutput(image2);
    print("Second output : ${output2.length}");
    return _faceRecognitionRepository.compareFace(output, output2);
  }

  bool compareData(List<double> data1, List<double> data2) {
    return _faceRecognitionRepository.compareFace(data1, data2);
  }
}
