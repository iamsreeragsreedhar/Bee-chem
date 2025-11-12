import 'package:bee_chem/feature/login/Domain/Entity/login_entity.dart';

class LoginModel extends LoginEntity {
  LoginModel({required super.accessToken, required super.status});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      accessToken: json['access_token'] ?? "",
      status: json['status'].toString(),
    );
  }
}
