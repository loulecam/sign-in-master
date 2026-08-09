import 'package:get_it/get_it.dart';
import 'package:mobile_sign_in/model/class/person.dart';
import 'package:mobile_sign_in/repositories/database/database_repository.dart';

class DatabaseService {
  GetIt _getIt = GetIt.instance;
  late DatabaseRepository _databaseRepository;

  DatabaseService({DatabaseRepository? databaseRepository}) {
    _databaseRepository = databaseRepository ?? _getIt.get<DatabaseRepository>();
  }

  Future<Person?> getRegisteredPerson() async {
    return _databaseRepository.getPerson();
  } 

  Future<void> registerPerson(Person person) async {
    return _databaseRepository.savePerson(person);
  }

  Future<void> resetData() {
    return _databaseRepository.deletePerson();
  }
}