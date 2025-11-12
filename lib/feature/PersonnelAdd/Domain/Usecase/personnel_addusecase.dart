import 'package:bee_chem/feature/PersonnelAdd/Data/Repositories/personnel_addImpl.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/PersonneladdEntity.dart.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Repository/personnel_add.dart';

class PersonnelAddusecase {
  final PersonnelAddRepository repository;

  PersonnelAddusecase({required this.repository});
  Future<PersonneladdEntity>PersonneldataPost(data, token)async{
    return await repository.Personneldetailpost(data, token);
  }
}