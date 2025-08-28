import 'package:country_flags/country_flags.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import '../onboard/controller/splash_screenVM.dart';

class About extends StatelessWidget {
  const About({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SplashScreenVM splashServices = Get.put(SplashScreenVM());
    final size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Container(
        height: size.height * 1.1,
        color: Colors.white,
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Language Switcher ---
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 50,
                    width: 150,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(47),
                      border: Border.all(color: StyleColor.darkBlue, width: 1),
                      color: Colors.white,
                    ),
                    child: DropdownButton<String>(
                      value: Get.locale?.languageCode == 'en' ? 'en_US' : 'km_KM',
                      isExpanded: true,
                      underline: Container(),
                      icon: Icon(Icons.arrow_downward, color: StyleColor.darkBlue),
                      onChanged: (value) {
                        if (value == 'en_US') {
                          context.setLocale(const Locale('en', 'US'));
                          splashServices.changeLocale('en', 'US');
                        } else {
                          context.setLocale(const Locale('km', 'KM'));
                          splashServices.changeLocale('km', 'KM');
                        }
                      },
                      items: [
                        {'code': 'en_US', 'flagCode': 'gb', 'name': 'English'},
                        {'code': 'km_KM', 'flagCode': 'kh', 'name': 'ភាសាខ្មែរ'},
                      ].map<DropdownMenuItem<String>>((value) {
                        return DropdownMenuItem<String>(
                          value: value['code'],
                          child: Row(
                            children: [
                              CountryFlag.fromCountryCode(
                                value['flagCode']!,
                                height: 24,
                                width: 24,
                              ),
                              const SizedBox(width: 10),
                              Text(value['name']!),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),

            // --- Logo ---
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Image.asset(
                  'assets/icon/logo.png',
                  height: 200,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- Translatable Texts ---
            Text(
              tr('about_project'), // ✅ key for translation
              style: StyleText.subTitleDetailBoldStyle,
            ),
            const SizedBox(height: 10),
            Text(
              tr('app_description'),// ✅ key for translation
              style: StyleText.statusSelect,
              textAlign: TextAlign.justify,
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}