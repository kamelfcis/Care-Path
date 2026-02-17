part of 'add_patient_cubit.dart';

@immutable
sealed class AddPatientState {}

final class AddPatientInitial extends AddPatientState {}

final class AddPatientLoading extends AddPatientState {}

final class AddPatientSuccess extends AddPatientState {}

final class AddPatientFailure extends AddPatientState {
  final String errorMessage;
  AddPatientFailure({required this.errorMessage});
}

//
final class DateSelectedState extends AddPatientState {}

final class DateNotSelected extends AddPatientState {}
//
final class EnterValidPhoneNumber extends AddPatientState {}

final class PatientTypeSelected extends AddPatientState {}
