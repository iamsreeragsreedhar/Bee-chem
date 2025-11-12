part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  factory HomeState({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @Default(false) bool isfailure,
    @Default(false) String ErrorMsg,
    @Default([]) List<HomeEntity> dataList,
  }) = _HomeState;
}
