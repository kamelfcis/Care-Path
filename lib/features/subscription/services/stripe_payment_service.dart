import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class StripePaymentService {
  static String get _secretKey => dotenv.env['STRIPE_SECRET_KEY'] ?? '';

  late final Dio _dio;

  StripePaymentService() {
    _dio = Dio(BaseOptions(
      baseUrl: 'https://api.stripe.com/v1',
      headers: {
        'Authorization': 'Bearer $_secretKey',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
    ));
  }

  /// Create a PaymentIntent on Stripe
  Future<Map<String, dynamic>> createPaymentIntent({
    required int amountInCents,
    required String currency,
    String? customerEmail,
  }) async {
    try {
      final data = {
        'amount': amountInCents.toString(),
        'currency': currency,
        'payment_method_types[]': 'card',
      };

      if (customerEmail != null) {
        data['receipt_email'] = customerEmail;
      }

      final response = await _dio.post(
        '/payment_intents',
        data: data,
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );

      log('✅ PaymentIntent created: ${response.data['id']}');
      return response.data;
    } catch (e) {
      log('❌ Error creating PaymentIntent: $e');
      rethrow;
    }
  }
}





