import 'package:detect_ovarian_cancer/core/cache/cache_helper.dart';
import 'package:detect_ovarian_cancer/core/di/dependancy_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocaleState {
  final Locale locale;
  const LocaleState(this.locale);
}

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit()
      : super(LocaleState(Locale(getIt<CacheHelper>().language)));

  Future<void> changeLanguage(String langCode) async {
    await getIt<CacheHelper>().setLanguage(langCode);
    emit(LocaleState(Locale(langCode)));
  }

  void toggleLanguage() {
    final current = getIt<CacheHelper>().language;
    final newLang = current == 'en' ? 'ar' : 'en';
    changeLanguage(newLang);
  }

  bool get isArabic => state.locale.languageCode == 'ar';
}





