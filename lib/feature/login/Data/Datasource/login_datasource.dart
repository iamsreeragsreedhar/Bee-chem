import 'dart:convert';

import 'package:bee_chem/core/Network/ApiClient.dart';
import 'package:bee_chem/feature/login/Data/Models/login_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class LoginDatasource {
  Future<LoginModel> login(Map<String, dynamic> data);
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class LoginDatasourceImpl extends LoginDatasource {
  final Apiclient apiClient;
  final SharedPreferences prefs;

  LoginDatasourceImpl(this.prefs, {required this.apiClient});
  @override
  Future<LoginModel> login(Map<String, dynamic> data) async {
    final response = await apiClient.loginPost(data);
    print("data in datasource $data");
    final jsonBody = jsonDecode(response.body);
    if (response.statusCode == 200 && jsonBody['status'] == true) {
      return LoginModel.fromJson(jsonBody);
    } else {
      throw Exception(jsonBody["message"] ?? "Login failed");
    }
  }

  @override
  Future<String?> getToken() async {
    return await prefs.getString("access_token");
  }

  @override
  Future saveToken(String token) async {
    return await prefs.setString("access_token", token);
  }

  @override
  Future clearToken() async {
    return await prefs.remove("access_token");
  }
}
