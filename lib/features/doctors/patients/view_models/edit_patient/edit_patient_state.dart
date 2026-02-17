part of 'edit_patient_cubit.dart';

@immutable
sealed class EditPatientState {}

final class EditPatientInitial extends EditPatientState {}

final class EditPatientLoading extends EditPatientState {}

final class EditPatientSuccess extends EditPatientState {
  final PatientModel updatedPatient;
  EditPatientSuccess({required this.updatedPatient});
}

final class EditPatientFailure extends EditPatientState {
  final String errorMessage;
  EditPatientFailure({required this.errorMessage});
}

final class EditDateSelectedState extends EditPatientState {}

final class EditDateNotSelected extends EditPatientState {}

final class EditEnterValidPhoneNumber extends EditPatientState {}

final class EditPatientTypeSelected extends EditPatientState {}





