import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static late Box hive;
  static const token = "token";
  static const firstTime = "first_time";
  static const profileCompleted = "profile_completed";
  static const kycCompleted = "kyc_completed";
  static const fcmToken = "fcmToken";
  static const vendorId = "vendor_id";
  static const otpSessionID = "otp_session_id";
  static const startDate = "start_date";
  static const endDate = "end_date";


  static Future<void> init() async {
    await Hive.initFlutter();
    hive = await Hive.openBox('jeevanSakhi');
  }

  static bool? get getFirstTime => hive.get(firstTime);
  static bool? get getProfileCompleted => hive.get(profileCompleted);
  static bool? get getKycCompleted => hive.get(kycCompleted);
  static String? get getToken => hive.get(token);
  static String? get getFcmToken => hive.get(fcmToken);
  static String? get getVendorId => hive.get(vendorId);
  static String? get getOtpSessionId => hive.get(otpSessionID);
  static DateTime? get getStartDate => hive.get(startDate);
  static DateTime? get getEndDate => hive.get(endDate);

  static Future<void> setFirstTimeState(bool? val) async => await hive.put(firstTime, val);
  static Future<void> setProfileCompleted(bool? val) async => await hive.put(profileCompleted, val);
  static Future<void> setKycCompleted(bool? val) async => await hive.put(kycCompleted, val);
  static Future<void> setToken(String? val) async => await hive.put(token, val);
  static Future<void> setFcmToken(String? val) async => await hive.put(fcmToken, val);
  static Future<void> setVendorId(String? val) async => await hive.put(vendorId, val);
  static Future<void> setOtpSessionId(String? val) async => await hive.put(otpSessionID, val);
  static Future<void> setStartDate(DateTime? val) async => await hive.put(startDate, val);
  static Future<void> setEndDate(DateTime? val) async => await hive.put(endDate, val);

  static Future<void> clearHive() async => await hive.clear();
}
