part of 'patient_scans_cubit.dart';

@immutable
sealed class PatientScansState {}

final class PatientScansInitial extends PatientScansState {}

final class GetPatientScansLoading extends PatientScansState {}

final class GetPatientScansSuccess extends PatientScansState {}

final class GetPatientScansFailure extends PatientScansState {
  final String message;
  GetPatientScansFailure({required this.message});
}
