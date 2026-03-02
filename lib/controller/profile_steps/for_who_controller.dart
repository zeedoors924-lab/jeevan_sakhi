import 'package:get/get.dart';

class ForWhoController extends GetxController {
  var selectedIndex = 0.obs;
  RxString selectedValue = 'My Self'.obs;
  var profileManageBy = "".obs;

  final List<String> profileManageByOptions = ['My Self', 'My Son', 'My Daughter', 'My Brother', 'My Sister', 'My Friend', 'My Friend'];



  final List<Map<String, dynamic>> members = [
    {'name': 'My Self', 'icon': 'assets/svgs/self.svg'},
    {'name': 'My Son', 'icon': 'assets/svgs/son_daughter.svg'},
    {'name': 'My Daughter', 'icon': 'assets/svgs/son_daughter.svg'},
    {'name': 'My Brother', 'icon': 'assets/svgs/bother_sister.svg'},
    {'name': 'My Sister', 'icon': 'assets/svgs/bother_sister.svg'},
    {'name': 'My Friend', 'icon': 'assets/svgs/bother_sister.svg'},
    {'name': 'My Friend', 'icon': 'assets/svgs/bother_sister.svg'},
  ];

  void selectMember(int index) {
    selectedIndex.value = index;
    selectedValue.value = members[index]['name'];
  }
}
