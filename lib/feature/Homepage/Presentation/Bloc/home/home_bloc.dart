// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:bee_chem/feature/Homepage/Domain/Entity/home_entity.dart';
import 'package:bee_chem/feature/Homepage/Domain/Usecase/home_usecase.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent,HomeState> {
  final HomeUsecase usecase;
  HomeBloc(
    this.usecase,
  ) : super(HomeState()){
    on<GetPersonneldetails>(_getDetails);
    
  }

  _getDetails(GetPersonneldetails event, Emitter<HomeState>emit)async{
    emit(state.copyWith(isLoading: true));
    try {
       final token = await usecase.getToken();
       if (token == null || token.isEmpty) {
        emit(state.copyWith(
          isLoading: false,
          ErrorMsg: "No token found. Please login again.",
        ));
        return;
      }
      final result = await usecase.call(token);
      result.fold((failure){
        emit(state.copyWith(
          isfailure: true,
          ErrorMsg: failure.toString()
        ));
      }, (data){
        emit(state.copyWith(
          isfailure: false,
          isLoading: false,
          isSuccess: true,
          dataList: data
        ));

      });
    } catch (e) {
       emit(state.copyWith(
        isLoading: false,
        isfailure: true,
        ErrorMsg: e.toString(),
      ));
      
    }

  }
}
