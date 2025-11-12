import 'dart:convert';

import 'package:bee_chem/core/Network/ApiClient.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Model/personnelAdd_model.dart';

abstract class personneladd_source {
  Future<PersonneladdModel> PostpersonnelDetails(Map<String, dynamic> data,token);
}

class personneladd_sourceImpl extends personneladd_source {
  final Apiclient client;

  personneladd_sourceImpl({required this.client});
  @override
  Future<PersonneladdModel> PostpersonnelDetails(
    Map<String, dynamic> data,token
  ) async {
      final resposne = await client.PersonnelDetailPost(data,token);
      final decodedata = jsonDecode(resposne.body);
      if (resposne.statusCode == 200 && decodedata['status'] == true) {
        return PersonneladdModel.fromJson(decodedata);
      } else {
        throw Exception(decodedata["message"] ?? "Login failed");
      }
    
  }
}
