import 'package:bee_chem/feature/login/Domain/Repository/login_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginUsecase {
  final LoginRepository repository;

  LoginUsecase( {required this.repository});
  Future login(Map<String, dynamic> data) {
    return repository.login(data);
  }

  Future gettoken() {
    return repository.getToken();
  }

  Future saveToken(token) {
    return repository.saveToken(token);
  }

  Future clarToken(token) {
    return repository.clearToken();
  }
}
