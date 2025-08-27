
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../utils/routes/routes_name.dart';

class SplashScreenVM extends GetxController with GetSingleTickerProviderStateMixin {

  TabController? controller ;

  RxBool checkLang = true.obs;

  SharedPreferences? prefs ;


  checkLanguage() async {
     checkLang.value = await prefs?.getBool('check')??true;
  }

  saveLannge(){
    prefs?.setBool('check', false) ;
  }


  void changeLocale(String languageCode, String countryCode) {
    var locale = Locale(languageCode, countryCode);
    print(locale);
    Get.updateLocale(locale);
    update(); // Notify listeners
  }


  void checkAuthentication(BuildContext context) async {
    if (kIsWeb) {
      FirebaseAuth.instance.authStateChanges().listen((user) {
        if (user != null) {
          Navigator.popAndPushNamed(context, RoutesName.adminScreen);
        } else {
          Navigator.popAndPushNamed(context, RoutesName.loginScreen);
        }
      });
    } else {

      print(checkLang.value);

      if(checkLang.value == false){
        Future.delayed(Duration(milliseconds: 1500),() {
          Navigator.pushReplacementNamed(context, RoutesName.homeScreen);
        },);

      }

    }
  }

  @override
  Future<void> onInit() async {
    var initialIndex = Get.locale?.languageCode == 'en' ? 0 : 1;
    controller = TabController(length: 2, vsync: this,initialIndex: initialIndex);
    prefs = await SharedPreferences.getInstance();
    await checkLanguage();
    checkAuthentication(Get.context!);
    super.onInit();
  }


}
