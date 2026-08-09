import 'package:mobile_sign_in/providers/provider.dart';
import 'package:mobile_sign_in/repositories/request/request_repository.dart';

class LiveProvider extends Provider {
  String baseUrl;

  LiveProvider(this.baseUrl);

  @override
  initRepositories() {
    super.initRepositories();
    getIt.registerSingleton<RequestRepository>(LiveRequestRepository(baseUrl));
  }
}
