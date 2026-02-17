part of 'scan_cubit.dart';

@immutable
sealed class ScanState {}

// scan image states
final class ScanInitial extends ScanState {}

final class ScanAnalysisLoading extends ScanState {}

final class ScanAnalysisSuccess extends ScanState {}

final class ScanAnalysisFailure extends ScanState {
  final String errorMessage;
  ScanAnalysisFailure({required this.errorMessage});
}

//
final class GetPatientsLoading extends ScanState {}

final class GetPatientsSuccess extends ScanState {}

final class GetPatientsFailure extends ScanState {
  final String errorMessage;
  GetPatientsFailure({required this.errorMessage});
}

//
final class ScanImagePickedSuccess extends ScanState {}

final class ScanImagePickedFailure extends ScanState {
  final String errorMessage;
  ScanImagePickedFailure({required this.errorMessage});
}

//
final class SelectPatient extends ScanState {}

//
final class ScanLimitReached extends ScanState {}
