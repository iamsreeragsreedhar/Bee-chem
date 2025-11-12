import 'package:bee_chem/core/error/failures.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Datasource/roles_datasouce.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/roles_entity.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Repository/roles_repository.dart';
import 'package:dartz/dartz.dart';

class RolesgetImpl extends RolesRepository {
  final RolesDatasouce datasource;

  RolesgetImpl({required this.datasource});
  @override
  Future<Either<Failure, List<RolesEntity>>> Rolesget(token) async {
    try {
      final response = await datasource.Rolesget(token);
      return Right(response);
    } catch (e) {
      throw Left(ServerFailure(e.toString()));
    }
  }
}
