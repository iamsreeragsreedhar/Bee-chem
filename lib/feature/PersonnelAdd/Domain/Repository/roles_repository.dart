import 'package:bee_chem/core/error/failures.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/roles_entity.dart';
import 'package:dartz/dartz.dart';
abstract class RolesRepository {
  Future <Either<Failure,List<RolesEntity>>>Rolesget(token);
}