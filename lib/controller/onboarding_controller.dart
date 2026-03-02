import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';

class OnboardingController extends GetxController {
  RxInt currentIndex = 0.obs;
  var pageController = PageController();
  List images = [
    'assets/images/onboard_image1.png',
    'assets/images/onboard_image2.png',
    'assets/images/onboard_image3.png',
  ];
  List title = ['Trusted Indian Matrimony', '100% Verified Profiles', 'Match by culture & values'];
  List description = [
    'Join millions of happy couples who founder their soulmate through our trusted platform.',
    'We manually screen every profile to ensure you meet real and genuine people.',
    'Find someone who shares your traditions,beliefs, and family values.',
  ];
  void nextPage() {
    if (currentIndex.value < images.length - 1) {
      pageController.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.ease
      );
    }
  }
  void onTapNext(){
    if(currentIndex.value==2){
      Get.toNamed(Routes.createProfileScreen);
    }else{
      nextPage();
    }
  }
}
