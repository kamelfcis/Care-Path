part of 'subscription_cubit.dart';

@immutable
sealed class SubscriptionState {}

final class SubscriptionInitial extends SubscriptionState {}

final class SubscriptionLoading extends SubscriptionState {}

final class SubscriptionLoaded extends SubscriptionState {
  final SubscriptionModel subscription;
  SubscriptionLoaded({required this.subscription});
}

final class SubscriptionNotFound extends SubscriptionState {}

final class SubscriptionPurchaseLoading extends SubscriptionState {
  final String loadingPlan;
  SubscriptionPurchaseLoading({required this.loadingPlan});
}

final class SubscriptionPurchaseSuccess extends SubscriptionState {
  final SubscriptionModel subscription;
  SubscriptionPurchaseSuccess({required this.subscription});
}

final class SubscriptionPurchaseFailure extends SubscriptionState {
  final String errorMessage;
  SubscriptionPurchaseFailure({required this.errorMessage});
}

final class SubscriptionPaymentSheetReady extends SubscriptionState {
  final String clientSecret;
  final String plan;
  SubscriptionPaymentSheetReady({
    required this.clientSecret,
    required this.plan,
  });
}

final class SubscriptionFreePlanActivated extends SubscriptionState {
  final SubscriptionModel subscription;
  SubscriptionFreePlanActivated({required this.subscription});
}

