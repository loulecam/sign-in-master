import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/repositories/request/request_repository.dart';

class RequestService {
  GetIt _getIt = GetIt.instance;
  late RequestRepository _requestRepository;

  RequestService({RequestRepository? requestRepository}) {
    _requestRepository = requestRepository ?? _getIt.get<RequestRepository>();
  }

  Future<RequestRepositoryGetHashResponse> getHash() {
    return _requestRepository.getHash();
  }

  Future<bool> sendSignedHash(String signature) {
    return _requestRepository.sendSignedHash(signature);
  }
}
