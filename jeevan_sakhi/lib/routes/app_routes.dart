import 'package:get/get.dart';
import 'package:jeevan_sakhi/screen/Messages/chat_screen.dart';
import 'package:jeevan_sakhi/screen/Messages/messages_screen.dart';
import 'package:jeevan_sakhi/screen/auth/create_account_screen.dart';
import 'package:jeevan_sakhi/screen/auth/create_new_pass_screen.dart';
import 'package:jeevan_sakhi/screen/auth/email_screen.dart';
import 'package:jeevan_sakhi/screen/auth/forgot_otp_screen.dart';
import 'package:jeevan_sakhi/screen/auth/mobile_number_screen.dart';
import 'package:jeevan_sakhi/screen/auth/login_otp_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/address_info_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/application_info_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/constants/religion_caste_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/contact_details_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/create_profile_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/create_profile_steps_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/education_details_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/family_details_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/for_who_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/life_style_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/partner_preference_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/personal_details_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/uploads_screen.dart';
import 'package:jeevan_sakhi/screen/create_profile/your_application_screen.dart';
import 'package:jeevan_sakhi/screen/home/home_screen.dart';
import 'package:jeevan_sakhi/screen/interests/interests_screen.dart';
import 'package:jeevan_sakhi/screen/language/choose_language.dart';
import 'package:jeevan_sakhi/screen/onboarding/onboarding_screen.dart';
import 'package:jeevan_sakhi/screen/profile_view/profile_view_screen.dart';
import 'package:jeevan_sakhi/screen/search/search_profiles_screen.dart';
import 'package:jeevan_sakhi/screen/settings/settings_screen.dart';
import 'package:jeevan_sakhi/screen/splash/splash_screen.dart';
import 'package:jeevan_sakhi/screen/upgrade/upgrade_screen.dart';

class Routes {
  static const splashScreen = '/splashScreen';
  static const onBoardingScreen = '/onBoardingScreen';
  static const createProfileScreen = '/createProfileScreen';
  static const forWhoScreen = '/forWhoScreen';
  static const contactDetailsScreen = '/contactDetailsScreen';
  static const personalDetailsScreen = '/personalDetailsScreen';
  static const religionCasteScreen = '/religionCasteScreen';
  static const addressInfoScreen = '/addressInfoScreen';
  static const applicationInfoScreen = '/applicationInfoScreen';
  static const uploadsScreen = '/uploadsScreen';
  static const lifestyleScreen = '/lifestyleScreen';
  static const educationDetailsScreen = '/educationDetailsScreen';
  static const familyDetailsScreen = '/familyDetailsScreen';
  static const partnerPreferenceScreen = '/partnerPreferenceScreen';
  static const yourApplicationInfoScreen = '/yourApplicationInfoScreen';
  static const mobileNumberScreen = '/mobileNumberScreen';
  static const chooseLanguage = '/chooseLanguage';
  static const otpScreen = '/otpScreen';
  static const createProfileStepsScreen = '/createProfileStepsScreen';
  static const createAccountScreen = '/createAccountScreen';
  static const homeScreen = '/homeScreen';
  static const settingsScreen = '/settingsScreen';
  static const messagesScreen = '/messagesScreen';
  static const chatScreen = '/chatScreen';
  static const upgradeScreen = '/upgradeScreen';
  static const interestsScreen = '/interestsScreen';
  static const searchProfilesScreen = '/searchProfilesScreen';
  static const profileViewScreen = '/profileViewScreen';
  static const emailScreen = '/emailScreen';
  static const passOtpScreen = '/passOtpScreen';
  static const createNewPassScreen = '/createNewPassScreen';

  static List<GetPage> route = [
    GetPage(name: splashScreen, page: () => SplashScreen(), transition: Transition.fadeIn),
    GetPage(name: onBoardingScreen, page: () => OnboardingScreen(), transition: Transition.fadeIn),
    GetPage(name: createProfileScreen, page: () => CreateProfileScreen(), transition: Transition.fadeIn),
    GetPage(name: forWhoScreen, page: () => ForWhoScreen(), transition: Transition.fadeIn),
    GetPage(name: contactDetailsScreen, page: () => ContactDetailsScreen(), transition: Transition.fadeIn),
    GetPage(name: personalDetailsScreen, page: () => PersonalDetailsScreen(), transition: Transition.fadeIn),
    GetPage(name: religionCasteScreen, page: () => ReligionCasteScreen(), transition: Transition.fadeIn),
    GetPage(name: addressInfoScreen, page: () => AddressInfoScreen(), transition: Transition.fadeIn),
    GetPage(name: applicationInfoScreen, page: () => ApplicationInfoScreen(), transition: Transition.fadeIn),
    GetPage(name: uploadsScreen, page: () => UploadsScreen(), transition: Transition.fadeIn),
    GetPage(name: lifestyleScreen, page: () => LifestyleScreen(), transition: Transition.fadeIn),
    GetPage(name: educationDetailsScreen, page: () => EducationDetailsScreen(), transition: Transition.fadeIn),
    GetPage(name: familyDetailsScreen, page: () => FamilyDetailsScreen(), transition: Transition.fadeIn),
    GetPage(name: partnerPreferenceScreen, page: () => PartnerPreferenceScreen(), transition: Transition.fadeIn),
    GetPage(name: yourApplicationInfoScreen, page: () => YourApplicationInfoScreen(), transition: Transition.fadeIn),
    GetPage(name: mobileNumberScreen, page: () => MobileNumberScreen(), transition: Transition.fadeIn),
    GetPage(name: chooseLanguage, page: () => ChooseLanguage(), transition: Transition.fadeIn),
    GetPage(name: otpScreen, page: () => OtpScreen(), transition: Transition.fadeIn),
    GetPage(name: createProfileStepsScreen, page: () => CreateProfileStepsScreen(), transition: Transition.fadeIn),
    GetPage(name: createAccountScreen, page: () => CreateAccountScreen(), transition: Transition.fadeIn),
    GetPage(name: homeScreen, page: () => HomeScreen(), transition: Transition.fadeIn),
    GetPage(name: settingsScreen, page: () => SettingsScreen(), transition: Transition.fadeIn),
    GetPage(name: messagesScreen, page: () => MessagesScreen(), transition: Transition.fadeIn),
    GetPage(name: chatScreen, page: () => ChatScreen(), transition: Transition.fadeIn),
    GetPage(name: upgradeScreen, page: () => UpgradeScreen(), transition: Transition.fadeIn),
    GetPage(name: interestsScreen, page: () => InterestsScreen(), transition: Transition.fadeIn),
    GetPage(name: searchProfilesScreen, page: () => SearchProfilesScreen(), transition: Transition.fadeIn),
    GetPage(name: profileViewScreen, page: () => ProfileViewScreen(), transition: Transition.fadeIn),
    GetPage(name: emailScreen, page: () => EmailScreen(), transition: Transition.fadeIn),
    GetPage(name: passOtpScreen, page: () => ForgotOtpScreen(), transition: Transition.fadeIn),
    GetPage(name: createNewPassScreen, page: () => CreateNewPassScreen(), transition: Transition.fadeIn),
  ];
}
