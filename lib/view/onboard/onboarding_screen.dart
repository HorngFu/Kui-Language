
import 'package:country_flags/country_flags.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import '../../utils/routes/routes_name.dart';
import 'controller/splash_screenVM.dart';



class OnboardScreen extends StatefulWidget {

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  SplashScreenVM splashServices = Get.put(SplashScreenVM());

  @override
  Widget build(BuildContext context) {

    return Obx(() => Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            // height: 148,
            alignment: Alignment.bottomCenter,
            // decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(36),
            //     color: StyleColor.darkBlue
            // ),
          ),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       // Padding(
          //       //   padding: const EdgeInsets.all(8.0),
          //       //   child: Text(tr('title'),style: StyleText.logo,),
          //       // ),
          //     ],
          //   ),
          // ),
          Image.asset('assets/icon/logo.png', height: 200),
          if(splashServices.checkLang.value)
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(tr('selectLanguage'),style: StyleText.selectLang,),
                ),
                Container(
                  height: 50,
                  width: 250,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(47),
                      border: Border.all(color: StyleColor.darkBlue,width: 1)
                  ),
                  child: TabBar(
                    onTap: (value) {
                      if(value == 0){
                        context.setLocale(Locale('en', 'US'));
                        splashServices.changeLocale('en', 'US');
                      }else{
                        context.setLocale(Locale('km', 'KM'));
                        splashServices.changeLocale('km', 'KM');
                      }
                    },
                    controller: splashServices.controller,
                    indicatorPadding: EdgeInsets.all(4),
                    dividerColor: Colors.white,
                    indicatorWeight: 0,
                    dividerHeight: 0,
                    indicatorSize: TabBarIndicatorSize.tab, // Make the indicator full width
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(48),
                      color: StyleColor.darkBlue,

                    ),
                    labelStyle: TextStyle(color: Colors.white),
                    tabs: [
                      Tab(
                        child: Row(
                          children: [
                            CountryFlag.fromCountryCode(
                              'gb',
                              height: 24,
                              width: 24,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("English"),
                            )
                          ],
                        ),
                      ),
                      Tab(
                        child: Row(
                          children: [
                            CountryFlag.fromCountryCode(
                              'kh',
                              height: 24,
                              width: 24,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text("ភាសាខ្មែរ"),
                            )
                          ],
                        ),
                      )
                    ],
                  ),

                ),
              ],
            ),
          if(splashServices.checkLang.value)
            InkWell(
              onTap: (){
                splashServices.saveLannge();
                Navigator.pushReplacementNamed(context, RoutesName.homeScreen);
              },
              child: Container(
                height: 48,
                margin: EdgeInsets.only(bottom: 20,left: 12,right: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: StyleColor.darkBlue
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Spacer(),
                    Center(child: Text(tr('continue'),style: StyleText.loginButton,)),
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.arrow_forward_outlined,color: Colors.white,),
                    )
                  ],
                ),
              ),
            ),
          if(!splashServices.checkLang.value)
            SizedBox()
        ],
      ),
    ));
  }
}