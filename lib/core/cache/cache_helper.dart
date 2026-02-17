import 'dart:convert';

import 'package:detect_ovarian_cancer/features/auth/sign_in/models/doctor_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences sharedPreferences;

  //! Initialize the cache
  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  //! Save basic types
  Future<bool> saveData({required String key, required dynamic value}) async {
    if (value is bool) {
      return await sharedPreferences.setBool(key, value);
    } else if (value is String) {
      return await sharedPreferences.setString(key, value);
    } else if (value is int) {
      return await sharedPreferences.setInt(key, value);
    } else if (value is double) {
      return await sharedPreferences.setDouble(key, value);
    } else {
      throw Exception('Unsupported type');
    }
  }

  dynamic getData({required String key}) {
    return sharedPreferences.get(key);
  }

  String? getDataString({required String key}) {
    return sharedPreferences.getString(key);
  }

  Future<bool> removeData({required String key}) async {
    return await sharedPreferences.remove(key);
  }

  Future<bool> clearData() async {
    return await sharedPreferences.clear();
  }

  Future<bool> containsKey({required String key}) async {
    return sharedPreferences.containsKey(key);
  }

  //! Save DoctorModel in local storage
  Future<bool> saveDoctorModel(DoctorModel doctor) async {
    String userJson = jsonEncode(doctor.toJson());
    return await sharedPreferences.setString('doctor', userJson);
  }

  //! Get DoctorModel from local storage
  DoctorModel? getDoctorModel() {
    String? userJson = sharedPreferences.getString('doctor');
    if (userJson == null) return null;

    Map<String, dynamic> userMap = jsonDecode(userJson);
    return DoctorModel.fromJson(userMap);
  }

  //! Save login state
  Future<bool> setLoggedIn(bool value) async {
    return await sharedPreferences.setBool('isLoggedIn', value);
  }

  //! Check if user is logged in
  bool get isLoggedIn {
    return sharedPreferences.getBool('isLoggedIn') ?? false;
  }

  //! Save onboarding seen
  Future<bool> setOnBoardingSeen(bool value) async {
    return await sharedPreferences.setBool('onBoardingSeen', value);
  }

  //! Check if onboarding was seen
  bool get isOnBoardingSeen {
    return sharedPreferences.getBool('onBoardingSeen') ?? false;
  }

  //! Clear login data (for logout)
  Future<void> clearLoginData() async {
    await sharedPreferences.remove('isLoggedIn');
    await sharedPreferences.remove('doctor');
  }

  //! Save language preference
  Future<bool> setLanguage(String langCode) async {
    return await sharedPreferences.setString('language', langCode);
  }

  //! Get language preference
  String get language {
    return sharedPreferences.getString('language') ?? 'en';
  }
}
