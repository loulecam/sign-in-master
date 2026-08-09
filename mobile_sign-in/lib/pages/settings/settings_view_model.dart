import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/model/mvvm/view_events/pop_route_event.dart';
import 'package:mobile_sign_in/model/mvvm/view_model.dart';
import 'package:mobile_sign_in/services/database_service.dart';

class SettingsViewModel extends EventViewModel {
  final GetIt _getIt = GetIt.instance;

  late DatabaseService _databaseService;

  SettingsViewModel({DatabaseService? databaseService}) {
    _databaseService = databaseService ?? _getIt.get<DatabaseService>();
  }

  void resetData() async {
    await _databaseService.resetData();
    notify(const PopRouteEvent());
  }

  goBack() {
    notify(const PopRouteEvent());
  }


}