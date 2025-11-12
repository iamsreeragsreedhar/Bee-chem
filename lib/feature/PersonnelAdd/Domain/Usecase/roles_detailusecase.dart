import 'package:bee_chem/core/error/failures.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/roles_entity.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Repository/roles_repository.dart';
import 'package:dartz/dartz.dart';

class RolesDetailusecase {
  final RolesRepository repository;

  RolesDetailusecase({required this.repository});
  Future<Either<Failure, List<RolesEntity>>> call(token) async {
    return await repository.Rolesget(token);
  }
}
