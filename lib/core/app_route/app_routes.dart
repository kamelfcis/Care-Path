import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:detect_ovarian_cancer/core/network/api/dio_consumer.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/view_models/cubit/sign_in_cubit.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_in/views/screens/sign_in_screen.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_or_guest/views/screens/sign_or_guest_screen.dart';
import 'package:detect_ovarian_cancer/features/auth/sign_up/views/screens/sign_up_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/view_models/cubit/analysis_history_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_history/views/screens/analysis_history_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result/views/screens/analysis_result_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/analysis_result_details/views/screens/analysis_result_details_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/home/views/screens/home_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/patient_details/views/screens/patient_details_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/view_models/patients/patients_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/patients/views/screens/patients_screen.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/view_models/cubit/scan_cubit.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/views/screens/scan_screen.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/view_models/cubit/on_boarding_cubit.dart';
import 'package:detect_ovarian_cancer/features/on_boarding/views/screens/on_boarding_screen.dart';
import 'package:detect_ovarian_cancer/features/splash/views/screens/splash_screen.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.onBoardingScreen: (context) => BlocProvider(
          create: (context) => OnBoardingCubit(),
          child: const OnBoardingScreen(),
        ),
    RouteNames.signInScreen: (context) => BlocProvider(
          create: (context) => SignInCubit(),
          child: const SignInScreen(),
        ),
    RouteNames.signUpScreen: (context) => const SignUpScreen(),
    RouteNames.homeScreen: (context) => const HomeScreen(),
    RouteNames.patientsScreen: (context) => BlocProvider(
          create: (context) => PatientsCubit(),
          child: const PatientsScreen(),
        ),
    RouteNames.patientDetailsScreen: (context) => const PatientDetailsScreen(),
    RouteNames.scanScreen: (context) => BlocProvider(
          create: (context) => ScanCubit(apiConsumer: getIt<DioConsumer>()),
          child: const ScanScreen(),
        ),
    RouteNames.analysisResultScreen: (context) => const AnalysisResultScreen(),
    RouteNames.analysisHistoryScreen: (context) => BlocProvider(
          create: (context) => AnalysisHistoryCubit(),
          child: const AnalysisHistoryScreen(),
        ),
    RouteNames.signOrGuestScreen: (context) => const SignOrGuestScreen(),
    RouteNames.analysisResultDetailsScreen: (context) =>
        const AnalysisResultDetailsScreen(),
  };
}
