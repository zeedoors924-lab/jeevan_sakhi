import 'package:get/get.dart';

class UpgradeController extends GetxController {
  RxInt selectedPlan = 1.obs;

  final List plans = [
    {
      "duration": "3 Months",
      "price": "2,999",
      "monthly": "1000/month",
      "discount": "25% OFF",
      "originalPrice": "4,000"
    },
    {
      "duration": "6 Months",
      "price": "4,999",
      "monthly": "833/month",
      "discount": "40% OFF",
      "originalPrice": "10,000"
    },
    {
      "duration": "12 Months",
      "price": "2,999",
      "monthly": "667/month",
      "discount": "50% OFF",
      "originalPrice": "6,000"
    },
  ];
}