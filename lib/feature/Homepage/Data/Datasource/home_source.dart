import 'dart:convert';

import 'package:bee_chem/core/Network/ApiClient.dart';
import 'package:bee_chem/feature/Homepage/Data/Models/home_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class HomdataSource {
  Future<List<HomeModel>> getPersonnelDetails(token);
  Future<String?> getToken();
}

class HomdataSourceImpl extends HomdataSource {
  final SharedPreferences prefs;
  final Apiclient client;

  HomdataSourceImpl(this.prefs, {required this.client});
  @override
  Future<List<HomeModel>> getPersonnelDetails(token) async {
    final Response = await client.PersonaldetailGet(token);
    print("Home data source $Response");
    try {
      final detailresponseList = jsonDecode(Response.body);
      if (Response.statusCode == 200) {
        print("List DataSource $detailresponseList");
        final List DataList = detailresponseList['data'];
        print("DATALIST $DataList ");
        return DataList.map((item) => HomeModel.fromJson(item)).toList();
      } else {
        throw Exception(detailresponseList[0]["message"] ?? "Login failed");
      }
    } catch (e) {
      throw Exception("Failed to load personnel details");
    }
  }

  @override
  Future<String?> getToken() async {
    return prefs.getString("access_token");
  }
}
