part of 'personneladd_bloc.dart';

@freezed
abstract class PersonneladdEvent with _$PersonneladdEvent {
  const factory PersonneladdEvent.personneladddetails(Map<String,dynamic>data)=Personneladddetails;
  const factory PersonneladdEvent.getRolesdetails()=GetRolesdetails;
}