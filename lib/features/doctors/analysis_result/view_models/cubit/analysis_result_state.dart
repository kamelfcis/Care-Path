part of 'analysis_result_cubit.dart';

@immutable
sealed class AnalysisResultState {}

final class AnalysisResultInitial extends AnalysisResultState {}

final class SaveAnalysisResultLoading extends AnalysisResultState {}

final class SaveAnalysisResultSuccess extends AnalysisResultState {}

final class SaveAnalysisResultFailure extends AnalysisResultState {
  final String message;
  SaveAnalysisResultFailure({required this.message});
}
