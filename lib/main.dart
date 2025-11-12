import 'package:bee_chem/core/di/service_locator.dart';
import 'package:bee_chem/feature/Homepage/Presentation/Bloc/home/home_bloc.dart';
import 'package:bee_chem/feature/Homepage/Presentation/hompage.dart';
import 'package:bee_chem/feature/PersonnelAdd/Presentation/Bloc/personneladd/personneladd_bloc.dart';
import 'package:bee_chem/feature/login/Presentation/Bloc/login/login_bloc.dart';
import 'package:bee_chem/feature/login/Presentation/login.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InIt();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginBloc(sl())),
        BlocProvider(create: (context) => HomeBloc(sl())),
        BlocProvider(create: (context) => PersonneladdBloc(sl(),sl(),sl()))
        ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: Loginpage(),
        // home: Hompage(),
      ),
    );
  }
}
