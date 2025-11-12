import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/PersonneladdEntity.dart.dart';

abstract class PersonnelAddRepository {
  Future<PersonneladdEntity> Personneldetailpost(
    Map<String, dynamic> data,
    token,
  );
}
