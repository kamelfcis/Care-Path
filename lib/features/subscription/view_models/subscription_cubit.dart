import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/features/subscription/models/subscription_model.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/stripe_payment_service.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(SubscriptionInitial());

  final SubscriptionService _subscriptionService = getIt<SubscriptionService>();
  final StripePaymentService _stripeService = getIt<StripePaymentService>();

  SubscriptionModel? currentSubscription;

  String get _doctorId =>
      getIt<SupabaseClient>().auth.currentUser?.id ?? '';

  /// Check if the doctor already has an active subscription
  Future<void> checkSubscription() async {
    emit(SubscriptionLoading());
    try {
      final subscription =
          await _subscriptionService.getActiveSubscription(_doctorId);
      if (subscription != null) {
        currentSubscription = subscription;
        emit(SubscriptionLoaded(subscription: subscription));
      } else {
        emit(SubscriptionNotFound());
      }
    } catch (e) {
      log('❌ Error checking subscription: $e');
      emit(SubscriptionNotFound());
    }
  }

  /// Activate the free plan immediately
  Future<void> activateFreePlan() async {
    emit(SubscriptionPurchaseLoading(loadingPlan: 'free'));
    try {
      final subscription = await _subscriptionService.createSubscription(
        doctorId: _doctorId,
        plan: 'free',
      );
      if (subscription != null) {
        currentSubscription = subscription;
        emit(SubscriptionFreePlanActivated(subscription: subscription));
      } else {
        emit(SubscriptionPurchaseFailure(
            errorMessage: 'Failed to activate free plan'));
      }
    } catch (e) {
      emit(SubscriptionPurchaseFailure(errorMessage: e.toString()));
    }
  }

  /// Start the Stripe payment flow for a paid plan
  Future<void> purchasePlan(String plan) async {
    emit(SubscriptionPurchaseLoading(loadingPlan: plan));
    try {
      final amountInCents = plan == 'advanced' ? 1500 : 5500; // $15 or $55
      final email =
          getIt<SupabaseClient>().auth.currentUser?.email;

      // 1. Create PaymentIntent
      final paymentIntent = await _stripeService.createPaymentIntent(
        amountInCents: amountInCents,
        currency: 'usd',
        customerEmail: email,
      );

      final clientSecret = paymentIntent['client_secret'] as String;

      // 2. Initialize the Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'CarePath',
          style: ThemeMode.dark,
          appearance: const PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(
              primary: Color(0xFF4C9EFF),
              background: Color(0xFF1B3992),
              componentBackground: Color(0xFF3252B2),
              primaryText: Colors.white,
              secondaryText: Colors.white70,
              componentText: Colors.white,
              placeholderText: Colors.white38,
            ),
            shapes: PaymentSheetShape(
              borderRadius: 16,
            ),
          ),
        ),
      );

      // 3. Present the Payment Sheet
      await Stripe.instance.presentPaymentSheet();

      // 4. Payment succeeded → create subscription
      final subscription = await _subscriptionService.createSubscription(
        doctorId: _doctorId,
        plan: plan,
        stripePaymentId: paymentIntent['id'] as String,
      );

      if (subscription != null) {
        currentSubscription = subscription;
        emit(SubscriptionPurchaseSuccess(subscription: subscription));
      } else {
        emit(SubscriptionPurchaseFailure(
            errorMessage: 'Failed to activate subscription'));
      }
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Canceled) {
        // User cancelled the payment sheet
        emit(SubscriptionInitial());
      } else {
        emit(SubscriptionPurchaseFailure(
            errorMessage: e.error.localizedMessage ?? 'Payment failed'));
      }
    } catch (e) {
      log('❌ Payment error: $e');
      emit(SubscriptionPurchaseFailure(errorMessage: e.toString()));
    }
  }
}

