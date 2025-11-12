import 'package:bee_chem/feature/Homepage/Domain/Entity/home_entity.dart';
import 'package:flutter/foundation.dart';

class HomeModel extends HomeEntity {
  HomeModel({
    required super.name,
    required super.address,
    required super.contact_number,
    required super.status,
    required super.role,
  });
  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      name: json['first_name'] ?? "",
      address: json['address'] ?? "",
      contact_number: json['contact_number'] ?? "",
      status: json['status'] ?? "",
      role: (json['role_details'] as List<dynamic>)
          .map((role) => role_model.fromJson(role))
          .toList(),
    );
  }
}

class role_model extends role_details {
  role_model({required super.id, required super.role});

  factory role_model.fromJson(Map<String, dynamic> json) {
    return role_model(id: json['id'] ?? 0,
     role: json['role'] ?? '');
  }
}
