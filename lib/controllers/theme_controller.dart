import 'package:flutter_localization/services/storage_services.dart';
import 'package:get/state_manager.dart';

class ThemeController extends GetxController{
  final isDark = false.obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _loadTheme();
  }
  void _loadTheme()async{
    final saved = await StrogaeService.getTheme();
    if(saved!=null)isDark.value=saved;
  }
  void toggleTheme()async{
    isDark.value=!isDark.value;
    await StrogaeService.saveTheme(isDark.value);

  }
  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}