part of 'login_bloc.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(false) bool isloading,
    @Default(false) bool issuceess,
    @Default(false) bool isfailure,
    @Default('') String errormsg,
   
  }) = _$loginState;
}
