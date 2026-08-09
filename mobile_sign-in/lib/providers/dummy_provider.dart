import 'package:mobile_sign_in/providers/provider.dart';
import 'package:mobile_sign_in/repositories/request/dummy_request_repository.dart';
import 'package:mobile_sign_in/repositories/request/request_repository.dart';

class DummyProvider extends Provider {
  DummyProvider();

  @override
  initRepositories() {
    super.initRepositories();
    getIt.registerSingleton<RequestRepository>(DummyRequestRepository());
  }
}
