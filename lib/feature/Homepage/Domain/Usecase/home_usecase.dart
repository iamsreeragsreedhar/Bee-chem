import 'package:bee_chem/core/error/failures.dart';
import 'package:bee_chem/feature/Homepage/Domain/Entity/home_entity.dart';
import 'package:bee_chem/feature/Homepage/Domain/Repository/home_repository.dart';
import 'package:dartz/dartz.dart';

 class HomeUsecase {
  final HomeRepository respository;

  HomeUsecase({required this.respository});

  Future<Either<Failure, List<HomeEntity>>> call(token) async {
    return await respository.getDetails(token);
  }

  Future<String?>getToken()async{
    return await respository.getToken();
  }
}
