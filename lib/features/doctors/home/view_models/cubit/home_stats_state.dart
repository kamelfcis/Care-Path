part of 'home_stats_cubit.dart';

@immutable
sealed class HomeStatsState {}

final class HomeStatsInitial extends HomeStatsState {}

final class HomeStatsLoading extends HomeStatsState {}

final class HomeStatsLoaded extends HomeStatsState {}

final class HomeStatsError extends HomeStatsState {
  final String message;
  HomeStatsError({required this.message});
}





