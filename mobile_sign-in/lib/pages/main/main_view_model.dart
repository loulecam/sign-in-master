import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/model/class/person.dart';
import 'package:mobile_sign_in/model/mvvm/view_events/push_route_event.dart';
import 'package:mobile_sign_in/model/mvvm/view_model.dart';
import 'package:mobile_sign_in/pages/authenticate/authenticate_view.dart';
import 'package:mobile_sign_in/pages/register/register_view.dart';
import 'package:mobile_sign_in/pages/settings/settings_view.dart';
import 'package:mobile_sign_in/repositories/request/request_repository.dart';
import 'package:mobile_sign_in/services/authenticated_service.dart';
import 'package:mobile_sign_in/services/database_service.dart';
import 'package:mobile_sign_in/services/request_service.dart';
import 'package:mobile_sign_in/services/signature_service.dart';

class MainViewModel extends EventViewModel {
  GetIt _getIt = GetIt.instance;
  late DatabaseService _databaseService;
  late SignatureService _signatureService;
  late AuthenticatedService _authenticatedService;
  late RequestService _requestService;

  MainViewModelUiState? _uiState = MainViewModelLoading();

  MainViewModel(
      {DatabaseService? databaseService,
      SignatureService? signatureService,
      AuthenticatedService? authenticatedService,
      RequestService? requestService}) {
    _databaseService = databaseService ?? _getIt.get<DatabaseService>();
    _signatureService = signatureService ?? _getIt.get<SignatureService>();
    _authenticatedService = authenticatedService ?? _getIt.get<AuthenticatedService>();
    _requestService = requestService ?? _getIt.get<RequestService>();
    getPerson();
  }

  MainViewModelUiState? get uiState => _uiState;

  void getSignature() async {
    final uiState = _uiState as MainViewModelLoaded;
    uiState.signStatus = SignStatus.LOADING;
    notify();
    final data = await _requestService.getHash();
    switch (data) {
      case RequestRepositoryGetHashSuccess():
        if (data.hash != null)
          uiState.signStatus = SignStatus.SIGNATURE;
        else
          uiState.signStatus = SignStatus.NO_SIGNATURE;
      case RequestRepositoryGetHashError():
        uiState.signStatus = SignStatus.ERROR;
        notify();
        await Future.delayed(Duration(seconds: 5));
        uiState.signStatus = SignStatus.NO_SIGNATURE;
    }
    notify();
  }

  void signature() async {
    if (!_authenticatedService.isAuthenticated()) await notify(PushRouteEvent(AuthenticateView.route));
    updateAuthentication();
    if (_authenticatedService.isAuthenticated() && _uiState is MainViewModelLoaded) {
      (_uiState as MainViewModelLoaded).signStatus = SignStatus.PROCESSING_SIGNATURE;
      notify();
      RequestRepositoryGetHashResponse data = await _requestService.getHash();
      if (data is RequestRepositoryGetHashSuccess && (data as RequestRepositoryGetHashSuccess).hash != null) {
        String? signature = await _signatureService.saveSignature((data as RequestRepositoryGetHashSuccess).hash!);
        if (signature != null) {
          if (await _requestService.sendSignedHash(signature)) {
            (_uiState as MainViewModelLoaded).signStatus = SignStatus.SIGNED;
            notify();
            await Future.delayed(Duration(seconds: 5));
            (_uiState as MainViewModelLoaded).signStatus = SignStatus.NO_SIGNATURE;
          } else {
            (_uiState as MainViewModelLoaded).signStatus = SignStatus.ERROR;
            notify();
            await Future.delayed(Duration(seconds: 5));
            (_uiState as MainViewModelLoaded).signStatus = SignStatus.SIGNATURE;
          }
          notify();
        }
        print(signature);
      }
    }
  }

  void getPerson() async {
    try {
      Person? person = await _databaseService.getRegisteredPerson();
      _uiState = MainViewModelLoaded(person, _authenticatedService.isAuthenticated());
      getSignature();
    } catch (e) {
      _uiState = MainViewModelError(e.toString());
    }
    notify();
  }

  void updateAuthentication() async {
    if (uiState is MainViewModelLoaded) {
      (_uiState as MainViewModelLoaded).authenticated = _authenticatedService.isAuthenticated();
      notify();
    }
  }

  Future<void> register() async {
    await notify(PushRouteEvent(RegisterView.route));
    getPerson();
  }

  Future<void> authenticate() async {
    await notify(PushRouteEvent(AuthenticateView.route));
    updateAuthentication();
  }

  Future<void> settings() async {
    await notify(PushRouteEvent(SettingsView.route));
    getPerson();
  }
}

sealed class MainViewModelUiState {
  MainViewModelUiState();
}

class MainViewModelLoading extends MainViewModelUiState {
  MainViewModelLoading() : super();
}

class MainViewModelError extends MainViewModelUiState {
  final String message;

  MainViewModelError(this.message) : super();
}

class MainViewModelLoaded extends MainViewModelUiState {
  final Person? person;
  bool authenticated;

  SignStatus signStatus = SignStatus.LOADING;

  MainViewModelLoaded(this.person, this.authenticated) : super();
}

enum SignStatus { LOADING, NO_SIGNATURE, PROCESSING_SIGNATURE, SIGNATURE, SIGNED, ERROR }
