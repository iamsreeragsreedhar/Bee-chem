import 'package:bee_chem/feature/PersonnelAdd/Data/Datasource/personneladd_source.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/PersonneladdEntity.dart.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Repository/personnel_add.dart';

class PersonnelAddRepoimpl extends PersonnelAddRepository {
  final personneladd_source datasource;

  PersonnelAddRepoimpl({required this.datasource});
  @override
  Future<PersonneladdEntity> Personneldetailpost(
    Map<String, dynamic> data,
    token,
  ) async {
    return await datasource.PostpersonnelDetails(data, token);
  }
}
