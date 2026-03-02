import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jeevan_sakhi/helper/hive_helper.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jeevan Sakhi',
      initialRoute: Routes.splashScreen,
      getPages: Routes.route,
      builder: (context, child) {
        final data = MediaQuery.of(context);
        return MediaQuery(
          data: data.copyWith(textScaler: const TextScaler.linear(1)),
          child: child ?? const SizedBox(),
        );
      },
    );
  }
}

