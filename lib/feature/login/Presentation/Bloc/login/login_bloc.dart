// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer' show log;

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:bee_chem/feature/login/Domain/Usecase/login_usecase.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUsecase usecase;
  LoginBloc(this.usecase) : super(LoginState()) {
    on<Login>(_login);
  }

  _login(Login event, Emitter<LoginState> emit) async {
    emit(state.copyWith(isloading: true, isfailure: false, issuceess: false));
    try {
      final response = await usecase.login(event.data);
       await usecase.saveToken(response.accessToken);
       final savedToken = await usecase.gettoken();
      //  log("savedToken $savedToken");
      emit(state.copyWith(isloading: false, issuceess: true, isfailure: false));
    } catch (e) {
      emit(
        state.copyWith(
          isloading: false,
          issuceess: false,
          isfailure: true,
          errormsg: e.toString(),
        ),
      );
    }
  }
}
