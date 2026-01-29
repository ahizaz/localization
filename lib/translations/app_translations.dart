import 'package:get/get.dart';

class AppTranslations extends Translations{
  @override 
   Map<String,Map<String,String>>get keys=>{
    'en_US': {
          'hello': 'Hello',
          'change_language': 'Change Language',
        },
        'bn_BD': {
          'hello': 'হ্যালো',
          'change_language': 'ভাষা পরিবর্তন করুন',
        },
            'es_ES': {
          'hello': 'Hola',
          'change_language': 'Cambiar idioma',
        }
   };
}