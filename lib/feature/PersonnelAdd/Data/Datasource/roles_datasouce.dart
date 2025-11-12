import 'dart:convert';

import 'package:bee_chem/core/Network/ApiClient.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Model/roles_mddel.dart';

abstract class RolesDatasouce {
  Future<List<RolesModel>> Rolesget(token);
}

class RolesDatasouceImpl extends RolesDatasouce {
  final Apiclient client;

  RolesDatasouceImpl({required this.client});
  @override
  Future<List<RolesModel>> Rolesget(token) async {
    final result = await client.RolesdetailsGet(token);
    if (result.statusCode == 200) {
      print("result.statusCode${result.statusCode}");
      List data = jsonDecode(result.body);
      final DataList = data.map((item) => RolesModel.fromJson(item)).toList();
      return DataList;
    } else {
      throw Exception("Error in getting Roles in datasource");
    }
  }
}
