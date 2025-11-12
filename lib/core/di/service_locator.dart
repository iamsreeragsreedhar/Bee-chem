import 'package:bee_chem/core/Network/ApiClient.dart';
import 'package:bee_chem/feature/Homepage/Data/Datasource/home_source.dart';
import 'package:bee_chem/feature/Homepage/Data/Repository_impl/home_repo_impl.dart';
import 'package:bee_chem/feature/Homepage/Domain/Repository/home_repository.dart';
import 'package:bee_chem/feature/Homepage/Domain/Usecase/home_usecase.dart';
import 'package:bee_chem/feature/Homepage/Presentation/Bloc/home/home_bloc.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Datasource/personneladd_source.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Datasource/roles_datasouce.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Repositories/personnel_addImpl.dart';
import 'package:bee_chem/feature/PersonnelAdd/Data/Repositories/rolesget_impl.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Repository/personnel_add.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Repository/roles_repository.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Usecase/personnel_addusecase.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Usecase/roles_detailusecase.dart';
import 'package:bee_chem/feature/PersonnelAdd/Presentation/Bloc/personneladd/personneladd_bloc.dart';
import 'package:bee_chem/feature/login/Data/Datasource/login_datasource.dart';
import 'package:bee_chem/feature/login/Data/Repository_impl/login_repository_impl.dart';
import 'package:bee_chem/feature/login/Domain/Repository/login_repository.dart';
import 'package:bee_chem/feature/login/Domain/Usecase/login_usecase.dart';
import 'package:bee_chem/feature/login/Presentation/Bloc/login/login_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> InIt() async {
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);
  sl.registerLazySingleton<Apiclient>(() => Apiclient());
  sl.registerLazySingleton<LoginDatasource>(
    () => LoginDatasourceImpl(apiClient: sl(), sl()),
  );
  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(datasource: sl()),
  );
  sl.registerLazySingleton<LoginUsecase>(() => LoginUsecase(repository: sl()));
  sl.registerFactory(() => LoginBloc(sl()));

  //////Homepage
  sl.registerLazySingleton<HomdataSource>(
    () => HomdataSourceImpl(client: sl(), sl()),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepoImpl(datasource: sl()),
  );
  sl.registerLazySingleton<HomeUsecase>(() => HomeUsecase(respository: sl()));
  sl.registerFactory(() => HomeBloc(sl()));

  ///////personnelAdddetails
  sl.registerLazySingleton<personneladd_source>(
    () => personneladd_sourceImpl(client: sl()),
  );
  sl.registerLazySingleton<PersonnelAddRepository>(
    () => PersonnelAddRepoimpl(datasource: sl()),
  );
  sl.registerLazySingleton<PersonnelAddusecase>(
    () => PersonnelAddusecase(repository: sl()),
  );
  sl.registerFactory(() => PersonneladdBloc(sl(), sl(), sl()));

  ////////////// Roledetails

  sl.registerLazySingleton<RolesDatasouce>(
    () => RolesDatasouceImpl(client: sl()),
  );
  sl.registerLazySingleton<RolesRepository>(
    () => RolesgetImpl(datasource: sl()),
  );
  sl.registerLazySingleton<RolesDetailusecase>(
    () => RolesDetailusecase(repository: sl()),
  );
}
