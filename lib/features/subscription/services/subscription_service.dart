import 'dart:developer';

import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/features/subscription/models/subscription_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubscriptionService {
  final SupabaseClient _supabase = getIt<SupabaseClient>();

  /// Get the current doctor's active subscription
  Future<SubscriptionModel?> getActiveSubscription(String doctorId) async {
    try {
      final response = await _supabase
          .from('subscriptions')
          .select()
          .eq('doctor_id', doctorId)
          .eq('is_active', true)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (response != null) {
        return SubscriptionModel.fromJson(response);
      }
      return null;
    } catch (e) {
      log('❌ Error fetching subscription: $e');
      return null;
    }
  }

  /// Create a new subscription
  Future<SubscriptionModel?> createSubscription({
    required String doctorId,
    required String plan,
    String? stripePaymentId,
  }) async {
    try {
      // Deactivate any existing subscriptions
      await _supabase
          .from('subscriptions')
          .update({'is_active': false})
          .eq('doctor_id', doctorId)
          .eq('is_active', true);

      final now = DateTime.now();
      final endDate = plan == 'free'
          ? null
          : now.add(const Duration(days: 30)); // 30-day billing cycle

      final data = {
        'doctor_id': doctorId,
        'plan': plan,
        'start_date': now.toIso8601String(),
        'end_date': endDate?.toIso8601String(),
        'is_active': true,
        'stripe_payment_id': stripePaymentId,
      };

      final response = await _supabase
          .from('subscriptions')
          .insert(data)
          .select()
          .single();

      log('✅ Subscription created: $plan');
      return SubscriptionModel.fromJson(response);
    } catch (e) {
      log('❌ Error creating subscription: $e');
      rethrow;
    }
  }

  /// Get today's scan usage count
  Future<int> getTodayScanCount(String doctorId) async {
    try {
      final today = DateTime.now();
      final startOfDay =
          DateTime(today.year, today.month, today.day).toIso8601String();
      final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59)
          .toIso8601String();

      final response = await _supabase
          .from('daily_usage')
          .select()
          .eq('doctor_id', doctorId)
          .eq('usage_type', 'scan')
          .gte('created_at', startOfDay)
          .lte('created_at', endOfDay);

      return (response as List).length;
    } catch (e) {
      log('❌ Error fetching scan count: $e');
      return 0;
    }
  }

  /// Get today's chat usage count
  Future<int> getTodayChatCount(String doctorId) async {
    try {
      final today = DateTime.now();
      final startOfDay =
          DateTime(today.year, today.month, today.day).toIso8601String();
      final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59)
          .toIso8601String();

      final response = await _supabase
          .from('daily_usage')
          .select()
          .eq('doctor_id', doctorId)
          .eq('usage_type', 'chat')
          .gte('created_at', startOfDay)
          .lte('created_at', endOfDay);

      return (response as List).length;
    } catch (e) {
      log('❌ Error fetching chat count: $e');
      return 0;
    }
  }

  /// Record a usage (scan or chat)
  Future<void> recordUsage({
    required String doctorId,
    required String usageType, // 'scan' or 'chat'
  }) async {
    try {
      await _supabase.from('daily_usage').insert({
        'doctor_id': doctorId,
        'usage_type': usageType,
      });
      log('✅ Usage recorded: $usageType');
    } catch (e) {
      log('❌ Error recording usage: $e');
    }
  }

  /// Check if the doctor can perform a scan
  Future<bool> canPerformScan(String doctorId) async {
    final subscription = await getActiveSubscription(doctorId);
    if (subscription == null) return false; // No subscription

    if (subscription.hasUnlimitedScans) return true;

    final todayCount = await getTodayScanCount(doctorId);
    return todayCount < subscription.dailyScanLimit;
  }

  /// Check if the doctor can send a chat message
  Future<bool> canSendChatMessage(String doctorId) async {
    final subscription = await getActiveSubscription(doctorId);
    if (subscription == null) return false; // No subscription

    if (subscription.hasUnlimitedChat) return true;

    final todayCount = await getTodayChatCount(doctorId);
    return todayCount < subscription.dailyChatLimit;
  }

  /// Get remaining scan count for today
  Future<int> getRemainingScanCount(String doctorId) async {
    final subscription = await getActiveSubscription(doctorId);
    if (subscription == null) return 0;
    if (subscription.hasUnlimitedScans) return -1; // unlimited

    final todayCount = await getTodayScanCount(doctorId);
    return (subscription.dailyScanLimit - todayCount).clamp(0, 999);
  }

  /// Get remaining chat count for today
  Future<int> getRemainingChatCount(String doctorId) async {
    final subscription = await getActiveSubscription(doctorId);
    if (subscription == null) return 0;
    if (subscription.hasUnlimitedChat) return -1; // unlimited

    final todayCount = await getTodayChatCount(doctorId);
    return (subscription.dailyChatLimit - todayCount).clamp(0, 999);
  }
}





