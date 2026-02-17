part of 'reports_cubit.dart';

@immutable
abstract class ReportsState {}

class ReportsInitial extends ReportsState {}

class ReportsLoading extends ReportsState {}

class ReportsLoaded extends ReportsState {}

class ReportsError extends ReportsState {
  final String message;
  ReportsError({required this.message});
}

class ReportsFilterChanged extends ReportsState {}





