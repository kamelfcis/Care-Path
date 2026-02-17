import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/network/api/dio_consumer.dart';
import 'package:detect_ovarian_cancer/core/network/gemini/gemini_service.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/stripe_payment_service.dart';
import 'package:detect_ovarian_cancer/features/subscription/services/subscription_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final getIt = GetIt.instance;

Future<void> setupDI() async {
  final cacheHelper = CacheHelper();
  await cacheHelper.init();
  getIt.registerSingleton<CacheHelper>(cacheHelper);
  getIt.registerLazySingleton(() => Supabase.instance.client);
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton(() => DioConsumer(dio: getIt<Dio>()));
  getIt.registerLazySingleton(() => GeminiService());
  getIt.registerLazySingleton(() => SubscriptionService());
  getIt.registerLazySingleton(() => StripePaymentService());
}
