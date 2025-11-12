import 'package:bee_chem/core/error/failures.dart';
import 'package:bee_chem/feature/Homepage/Data/Models/home_model.dart';
import 'package:bee_chem/feature/Homepage/Domain/Entity/home_entity.dart';
import 'package:bee_chem/feature/login/Domain/Entity/login_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeEntity>>>getDetails(token);
  Future<String?> getToken();
}
