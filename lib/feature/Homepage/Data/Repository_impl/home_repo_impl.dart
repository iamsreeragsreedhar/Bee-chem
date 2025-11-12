import 'package:bee_chem/core/error/failures.dart';
import 'package:bee_chem/feature/Homepage/Data/Datasource/home_source.dart';
import 'package:bee_chem/feature/Homepage/Domain/Entity/home_entity.dart';
import 'package:bee_chem/feature/Homepage/Domain/Repository/home_repository.dart';
import 'package:bee_chem/feature/login/Domain/Entity/login_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeRepoImpl extends HomeRepository {
  final HomdataSource datasource;

  HomeRepoImpl({required this.datasource});

  @override
  Future<Either<Failure, List<HomeEntity>>> getDetails(token) async {
    try {
      final response = await datasource.getPersonnelDetails(token);
      print("response of repo $response");
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<String?> getToken() async{
   return  await datasource.getToken();
    
  }
}
