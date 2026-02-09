part of 'analysis_history_cubit.dart';

@immutable
abstract class AnalysisHistoryState {}

class AnalysisHistoryInitial extends AnalysisHistoryState {}

class AnalysisHistoryLoading extends AnalysisHistoryState {}

class AnalysisHistoryLoaded extends AnalysisHistoryState {}

class AnalysisHistoryError extends AnalysisHistoryState {
  final String message;
  AnalysisHistoryError({required this.message});
}

class FilterChanged extends AnalysisHistoryState {}
