// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:bee_chem/feature/PersonnelAdd/Domain/Enitity/roles_entity.dart';
import 'package:bee_chem/feature/PersonnelAdd/Domain/Usecase/roles_detailusecase.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bee_chem/feature/PersonnelAdd/Domain/Usecase/personnel_addusecase.dart';

part 'personneladd_bloc.freezed.dart';
part 'personneladd_event.dart';
part 'personneladd_state.dart';

class PersonneladdBloc extends Bloc<PersonneladdEvent, PersonneladdState> {
  final PersonnelAddusecase usecase;
  final SharedPreferences prefs;
  final RolesDetailusecase roleusecase;
  PersonneladdBloc(this.usecase, this.prefs, this.roleusecase)
    : super(const PersonneladdState()) {
    on<Personneladddetails>(_personneldetailsPost);
    on<GetRolesdetails>(_roledetailsget);
  }
  _personneldetailsPost(
    Personneladddetails event,
    Emitter<PersonneladdState> emit,
  ) async {
    emit(
      state.copyWith(
        isloading: true,
        isfailure: false,
        issuceess: false,
        Successmsg: "",
        errormsg: "",
      ),
    );
    try {
      print("inside the try");
      final token = await prefs.getString("access_token");
      if (token == null || token.isEmpty) {
        print("inside the if condition");
        emit(
          state.copyWith(
            isloading: false,
            errormsg: "No token found. Please login again.",
          ),
        );
        return;
      }
      print("token from sharedPrefernece in bloc $token");
      final response = await usecase.PersonneldataPost(event.data, token);

      log("response msge ${response.msg}");
      emit(
        state.copyWith(
          issuceess: true,
          Successmsg: response.msg,
          isloading: false,
          isfailure: false,
        ),
      );
    } catch (e) {
      print("inside the catch");
      print(e.toString());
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

  _roledetailsget(
    GetRolesdetails event,
    Emitter<PersonneladdState> emit,
  ) async {
    emit(
      state.copyWith(
        isloading: true,
        isfailure: false,
        issuceess: false,
        Successmsg: "",
        errormsg: "",
      ),
    );
    try {
      final token = await prefs.getString("access_token");
      print("token $token");
      if (token == null || token.isEmpty) {
        emit(
          state.copyWith(
            isloading: false,
            errormsg: "No token found. Please login again.",
          ),
        );
        return;
      }

      final result = await roleusecase.call(token);
      result.fold(
        (failure) {
          print("failure");
          emit(
            state.copyWith(
              isloading: false,
              issuceess: false,
              isfailure: true,
              errormsg: failure.toString(),
            ),
          );
        },
        (data) {
          print("Fetched roles count: ${data.length}");
          print("Roles content: $data");
          print("success");
          emit(
            state.copyWith(
              isloading: false,
              issuceess: true,
              isfailure: false,
              DataList: data,
            ),
          );
        },
      );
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
