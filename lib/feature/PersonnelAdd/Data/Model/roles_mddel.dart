import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/roles_entity.dart';

class RolesModel extends RolesEntity {
  RolesModel({required super.id, required super.role});
  factory RolesModel.fromJson(Map<String, dynamic> json) {
    return RolesModel(id: json['id'] ?? 0, role: json['role'] ?? "");
  }
}
