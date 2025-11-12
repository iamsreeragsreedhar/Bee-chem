import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/PersonneladdEntity.dart.dart';

class PersonneladdModel extends PersonneladdEntity {
  PersonneladdModel({
    required super.status,
    required super.id,
    required super.msg,
  });

  factory PersonneladdModel.fromJson(Map<String, dynamic> json) {
    return PersonneladdModel(
      status: json['status'],
      id: json['id'] ?? 0,
      msg: json['message'] ?? "",
    );
  }
}
