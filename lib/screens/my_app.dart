import 'package:flutter/material.dart';
import 'package:flutter_localization/controllers/language_controller.dart';
import 'package:flutter_localization/controllers/navigation_controller.dart';
import 'package:flutter_localization/controllers/theme_controller.dart';
import 'package:flutter_localization/translations/app_translations.dart' show AppTranslations;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class MyApp extends StatelessWidget {
  final LanguageController languageController = Get.find();
  final ThemeController themeController =Get.find();
  final NavigationController navigationController = Get.find();
   MyApp({super.key});
  final List<Widget> screens = [
   
 
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(()=>GetMaterialApp(
    debugShowCheckedModeBanner: false,
    translations: AppTranslations(),
    locale:languageController.locale.value,
    ));
    
  }
}