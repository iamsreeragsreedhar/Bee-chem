part of 'personneladd_bloc.dart';

@freezed
abstract class PersonneladdState with _$PersonneladdState {
  const factory PersonneladdState({
    @Default(false) bool isloading,
    @Default(false) bool issuceess,
    @Default(false) bool isfailure,
    @Default('') String errormsg,
    @Default('') String Successmsg,
    @Default([]) List<RolesEntity> DataList
  }) = _PersonneladdState;
  
}