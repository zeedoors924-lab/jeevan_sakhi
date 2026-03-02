import 'package:get/get.dart';

class ReligionCasteController extends GetxController {
  RxnString religion = RxnString();
  RxnString caste = RxnString();
  RxnString gothram = RxnString();
  RxnString star = RxnString();
  RxnString raasi = RxnString();
  RxnString padam = RxnString();
  RxnString khujaDhosham = RxnString();

  final religionOptions = ['Hindu', 'Muslim', 'Christian', 'Sikh', 'Jain', 'Other'];

  final casteOptions = ['Brahmin', 'Kshatriya', 'Vaishya', 'Shudra', 'Other'];

  final gothramOptions = ['Kashyapa', 'Bharadwaja', 'Vasishta', 'Atri', 'Other'];

  final starOptions = ['Ashwini', 'Bharani', 'Krittika', 'Rohini', 'Mrigashira', 'Other'];

  final raasiOptions = ['Aries', 'Taurus', 'Gemini', 'Cancer', 'Leo', 'Virgo', 'Libra', 'Scorpio', 'Sagittarius', 'Capricorn', 'Aquarius', 'Pisces'];

  final padamOptions = ['1', '2', '3', '4'];
}
