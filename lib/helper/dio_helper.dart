// import 'dart:convert';
// import 'dart:developer' as Gets;
// import 'package:dio/dio.dart' as diox;
// import 'package:flutter/material.dart';
// import 'package:logger/web.dart';
// import 'package:get/get.dart' as Get;
//
// import '../constants/api.dart' show Apis;
// import '../constants/custom_loader.dart' show Loader;
// import '../constants/custom_toast.dart' show showToast;
// import '../routes/app_routes.dart';
// import 'hive_helper.dart' show HiveHelper;
//
// final logger = Logger();
//
// class DioApiHelper {
//   late Map<String, dynamic> header;
//   final diox.Dio dio = diox.Dio();
//
//   DioApiHelper({bool? isTokeNeeded,bool? otp=false,String? otpToken}) {
//     header = isTokeNeeded == false
//         ? {'Content-Type': 'application/json', 'Accept': 'application/json'}
//         : otp == false?{
//       'Authorization': 'Bearer ${HiveHelper.getToken}',
//       'Content-Type': 'application/json',
//       'Accept': 'application/json'
//     }:{
//       'Authorization': 'Bearer ${HiveHelper.getToken}',
//       'Content-Type': 'application/json',
//       'X-Transaction-ID': otpToken,
//       'Accept': 'application/json'
//     };
//   }
//
//   Future<dynamic> post({required String url, required Map<String, dynamic> body,bool? thirdParty}) async {
//     try {
//       diox.Response response = await dio.post(Apis.baseUrl + url, options: diox.Options(headers: header), data: body);
//       Gets.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//       Loader.closeLoader();
//       return response.data;
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       Gets.log("StatusCode : ${e.response?.statusCode} \nApi : ${e.requestOptions.uri} \nBody : ${e.requestOptions.data} \nResponse : ${e.response?.data}");
//       print(e.response?.data);
//       if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
//         if(thirdParty != true) {
//           showToast(
//               e.response?.data['responseMsg'].toString() ??
//                   'Something went to wrong',
//               Colors.red);
//         }
//         showToast(e.response?.data['responseMsg'].toString() ?? 'Something went to wrong', Colors.red);
//       } else if (e.response?.statusCode == 401) {
//         HiveHelper.clearHive();
//         Get.Get.offAllNamed(Routes.loginScreen);
//       } else {
//         showToast('Something went to wrong');
//       }
//       rethrow;
//     }
//   }
//
//   Future<dynamic> put({required String url, required Map<String, dynamic> body}) async {
//     try {
//       diox.Response response = await dio.put(Apis.baseUrl + url, options: diox.Options(headers: header), data: body);
//       Gets.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//       if (response.data["success"] == true) {
//         Gets.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//         Loader.closeLoader();
//         return response.data;
//       } else {
//         Loader.closeLoader();
//         Gets.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${response.data}");
//         if (response.data['responseMsg'] != null) {
//           showToast(response.data['responseMsg'].toString());
//         } else {
//           Gets.log(response.data);
//         }
//       }
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       Gets.log("StatusCode : ${e.response?.statusCode} \nApi : ${e.requestOptions.uri} \nBody : ${e.requestOptions.data} \nResponse : ${e.response?.data}");
//       if (e.response?.data['responseMsg'] != null) {
//         if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
//           showToast(e.response?.data['responseMsg'].toString() ?? 'Something went to wrong');
//         } else if (e.response?.statusCode == 401) {
//           HiveHelper.clearHive();
//           // Get.offAllNamed(Routes.getStartedScreen);
//         } else {
//           showToast('Something went to wrong');
//         }
//       } else {
//         logger.e(e);
//       }
//       rethrow;
//     }
//     return null;
//   }
//
//   Future<dynamic> delete({required String url, Map<String, dynamic>? body}) async {
//     try {
//       diox.Response response = await dio.delete(Apis.baseUrl + url, options: diox.Options(headers: header), data: body);
//       Gets.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//       if (response.data["success"] == true) {
//         Gets.log("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)}");
//         Loader.closeLoader();
//         return response.data;
//       } else {
//         Loader.closeLoader();
//         logger.e("StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${response.data}");
//         if (response.data['responseMsg'] != null) {
//           showToast(response.data['responseMsg'].toString());
//         } else {
//           logger.e(response.data);
//         }
//       }
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       logger.e("StatusCode : ${e.response?.statusCode} \nApi : ${e.requestOptions.uri} \nBody : ${e.requestOptions.data} \nResponse : ${e.response?.data}");
//       if (e.response?.data['responseMsg'] != null) {
//         if (e.response?.statusCode == 400) {
//           showToast(e.response?.data['responseMsg'].toString() ?? 'Something went to wrong');
//         } else if (e.response?.statusCode == 401) {
//           HiveHelper.clearHive();
//           // Get.offAllNamed(Routes.getStartedScreen);
//         } else {
//           showToast('Something went to wrong');
//         }
//       } else {
//         logger.e(e);
//       }
//       rethrow;
//     }
//     return null;
//   }
//
//   Future<dynamic> get({required String url, bool? showErrorToast = true, Map<String, dynamic>? body, bool? addBaseUrl = true,bool? isLoader}) async {
//     try {
//       diox.Response response = await dio.get('${addBaseUrl == true ? Apis.baseUrl : ""}$url', data: body, options: diox.Options(headers: header));
//       Gets.log(
//           "StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)} \nHeader : ${jsonEncode(response.requestOptions.headers)}");
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         if (isLoader == null) {
//           Loader.closeLoader();
//         }
//         return response.data;
//       } else {
//         if (showErrorToast == true) {
//           showToast(response.data['responseMsg']);
//         }
//         logger.e(response.data);
//       }
//     } on diox.DioException catch (e) {
//       Loader.closeLoader();
//       Gets.log(
//           "StatusCode : ${e.response?.statusCode} \nApi : ${e.response?.requestOptions.uri} \nBody : ${e.response?.requestOptions.data} \nResponse : ${jsonEncode(e.response?.data)} \nHeader : ${jsonEncode(e.response?.requestOptions.headers)}");
//
//       if (e.response?.statusCode == 400 || e.response?.statusCode == 403) {
//         if (showErrorToast == true) {
//           showToast(e.response?.data['responseMsg'].toString() ?? 'Something went to wrong');
//         }
//       } else if (e.response?.statusCode == 401) {
//         HiveHelper.clearHive();
//         Get.Get.offAllNamed(Routes.loginScreen);
//         // Get.offAllNamed(Routes.getStartedScreen);
//       } else {
//         if (showErrorToast == true) {
//           showToast('Something went to wrong');
//         }
//       }
//
//       rethrow;
//     }
//     return null;
//   }
//
//   Future<Map<String, dynamic>?> multipartPost({required diox.FormData data, required String url, String? method}) async {
//     try {
//       Gets.log("Parameter ${data.fields}");
//       diox.Response response = await dio.request('${Apis.baseUrl}$url',
//           options: diox.Options(
//             method: method ?? 'POST',
//             headers: {'Authorization': 'Bearer ${HiveHelper.getToken}', 'Content-Type': 'multipart/form-data'},
//           ),
//           data: data);
//       Gets.log(
//           "StatusCode : ${response.statusCode} \nApi : ${response.requestOptions.uri} \nBody : ${response.requestOptions.data} \nResponse : ${jsonEncode(response.data)} \nHeader : ${jsonEncode(response.requestOptions.headers)}");
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         return response.data;
//       }
//     } on diox.DioException catch (e) {
//       Gets.log(
//           "StatusCode : ${e.response?.statusCode} \nApi : ${e.response?.requestOptions.uri} \nBody : ${e.response?.requestOptions.data} \nResponse : ${jsonEncode(e.response?.data)} \nHeader : ${jsonEncode(e.response?.requestOptions.headers)}");
//       if (e.response?.data['responseMsg'] != null && e.response?.data['responseMsg'].runtimeType == String) {
//         showToast(e.response?.data['responseMsg'], Colors.red);
//       }
//       return e.response?.data;
//       // rethrow;
//     }
//     return null;
//   }
// }
