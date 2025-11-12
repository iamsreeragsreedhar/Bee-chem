import 'dart:convert';
import 'dart:developer';

import 'package:bee_chem/core/Network/Api_enpoints.dart';
import 'package:http/http.dart' as http;

class Apiclient {
  final BaseApi = "https://beechem.ishtech.live/api";
  Future<http.Response> loginPost(Map<String, dynamic> data) async {
    final url = "$BaseApi${ApiEndpoints().loginUrl}";
    print(url);
    try {
      final response = await http.post(
        body: jsonEncode(data),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        Uri.parse(url),
      );
      log(" Map data in client $data");
      return response;
    } catch (e) {
      return http.Response(
        jsonEncode({'error': 'Unexpected error occurred'}),
        500,
      );
    }
  }

  Future<http.Response> PersonaldetailGet(token) async {
    log("Access Token");
    print("Token of accessToken $token");

    final url = "$BaseApi${ApiEndpoints().personnel_detailsUrl}";
    final getReponse = await http.get(
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      Uri.parse(url),
    );
    try {
      if (getReponse.statusCode == 200) {
        log("✅ Data Fetched Successfully");
         print("getReponse.body${getReponse.body}");
      } else {
        print("❌ Failed: ${getReponse.statusCode}");
      }
      return getReponse;
    } catch (e) {
      return http.Response(
        jsonEncode({'error': 'Unexpected error occurred'}),
        500,
      );
    }
  }

    Future<http.Response> PersonnelDetailPost(Map<String, dynamic> data ,token) async {
    final url = "$BaseApi${ApiEndpoints().personnel_detailsAdd}";
    try {
      final response = await http.post(
        body: jsonEncode(data),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token",
        },
        Uri.parse(url),
      );
      log(" Map data in client $data");
      return response;
    } catch (e) {
      return http.Response(
        jsonEncode({'error': 'Unexpected error occurred'}),
        500,
      );
    }
  }


  Future<http.Response> RolesdetailsGet(token) async {
    final url = "$BaseApi${ApiEndpoints().rolesgeturl}";
    print("url of roles $url");
    final getReponse = await http.get(
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      Uri.parse(url),
    );
    try {
      if (getReponse.statusCode == 200) {
        log("✅ Roles Data Fetched Successfully");
         print("getReponse.body${getReponse.body}");
      } else {
        print("❌ Failed: ${getReponse.statusCode}");
      }
      return getReponse;
    } catch (e) {
      return http.Response(
        jsonEncode({'error': 'Unexpected error occurred'}),
        500,
      );
    }
  }

}
