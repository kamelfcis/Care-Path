// ignore_for_file: deprecated_member_use
import 'package:detect_ovarian_cancer/core/app_route/app_routes.dart';
import 'package:detect_ovarian_cancer/core/app_route/route_names.dart';
import 'package:detect_ovarian_cancer/core/localization/locale_cubit.dart';
import 'package:detect_ovarian_cancer/core/utilies/colors/app_colors.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocaleCubit(),
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, localeState) {
          return LayoutBuilder(
            builder: (context, constraints) {
              SizeConfig.init(context);
              return MaterialApp(
                // Force full rebuild when locale changes so all routes re-render
                key: ValueKey(localeState.locale.languageCode),
                navigatorKey: navigatorKey,
                debugShowCheckedModeBanner: false,
                builder: DevicePreview.appBuilder,
                useInheritedMediaQuery: true,
                locale: localeState.locale,
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('en'),
                  Locale('ar'),
                ],
                theme: ThemeData(
                  useMaterial3: true,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: AppColors.kPrimaryColor,
                    brightness: Brightness.light,
                  ),
                  scaffoldBackgroundColor: Colors.transparent,
                ),
                routes: AppRoutes.routes,
                initialRoute: RouteNames.splashScreen,
              );
            },
          );
        },
      ),
    );
  }
}
