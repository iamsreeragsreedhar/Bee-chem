import 'package:bee_chem/feature/login/Data/Datasource/login_datasource.dart';
import 'package:bee_chem/feature/login/Domain/Entity/login_entity.dart';
import 'package:bee_chem/feature/login/Domain/Repository/login_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginRepositoryImpl extends LoginRepository {
  final LoginDatasource datasource;

  LoginRepositoryImpl({required this.datasource});
  @override
  Future<LoginEntity> login(Map<String, dynamic> data) {
    return datasource.login(data);
  }

  @override
  Future<void> clearToken() async {
    return await datasource.clearToken();
  }

  @override
  Future<String?> getToken() async {
    return await datasource.getToken();
  }

  @override
  Future<void> saveToken(String token) async {
    return datasource.saveToken(token);
  }
}
