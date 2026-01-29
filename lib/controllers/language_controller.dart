import 'package:flutter/material.dart';
import 'package:flutter_localization/services/storage_services.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

class LanguageController extends GetxController{
  final locale = Locale('en','US').obs;
  @override
  void onInit() {
  _loadLanguage();
    super.onInit();
  }
  void _loadLanguage()async{
    final code = await StrogaeService.getLanguage();
    if(code!=null){
      if(code=='bn')locale.value=Locale('bn','BD');
      if(code=='es')locale.value=Locale('es','ES');
      Get.updateLocale(locale.value);
    }
  }
  void changeLanguage(String code)async{
    switch(code){
      case 'en':
      locale.value=Locale('en','US');
      break;
      case 'bn':
      locale.value=Locale('bn','BD');
      case 'es':
      locale.value=Locale('es','ES');
      break;
    }
    Get.updateLocale(locale.value);
    await StrogaeService.saveLanguage(code);
  }
  @override
  void onClose() {
    // Nothing special to dispose, reactive memory managed by GetX
    super.onClose();
  }

}