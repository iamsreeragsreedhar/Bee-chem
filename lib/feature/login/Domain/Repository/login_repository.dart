import 'package:bee_chem/feature/login/Domain/Entity/login_entity.dart';

abstract class LoginRepository {
   Future<LoginEntity> login(Map<String, dynamic> data);
     Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
   
}