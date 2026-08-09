import 'package:mobile_sign_in/repositories/request/request_repository.dart';

class DummyRequestRepository extends RequestRepository {
  @override
  Future<RequestRepositoryGetHashResponse> getHash() async {
    return Future.value(
        RequestRepositoryGetHashSuccess("fe4d431b56d0effa8573a82df7315934865c24ea4a04bbba1ac3a0f52536562c"));
  }

  @override
  Future<bool> sendSignedHash(String signature) {
    return Future.value(true);
  }
}
