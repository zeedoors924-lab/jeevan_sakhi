import 'package:get/get.dart';

class InterestsController extends GetxController {
  RxInt activeTab = 0.obs;

  final List receivedList = [
    {"name": "Priya Sing", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago"},
    {"name": "Priya Reddy", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago"},
    {"name": "Sruthi", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago"},
  ];

  final List sentList = [
    {"name": "Priya Sharma", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago", "status": "Pending"},
    {"name": "Anjali", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago", "status": "Accepted"},
  ];

  final List shortlist = [
    {"name": "Deepika", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago"},
    {"name": "Priya Sing", "age": "28 yrs", "job": "Software Engineer", "time": "2 hours ago"},
  ];
}