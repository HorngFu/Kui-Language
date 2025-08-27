import 'package:country_flags/country_flags.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:country_flags/country_flags.dart';

import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import '../onboard/controller/splash_screenVM.dart';

class About extends StatelessWidget {
  const About({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SplashScreenVM splashServices = Get.put(SplashScreenVM());
    final size = MediaQuery.of(context).size ;
    return SingleChildScrollView(
      child: Container(
        height: size.height*1.1,
        color: Colors.white,
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 50,
                    width: 150,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(47),
                      border: Border.all(color: StyleColor.darkBlue, width: 1),
                      color: Colors.white, // Optional: for dropdown background color
                    ),
                    child: DropdownButton<String>(
                      value: Get.locale?.languageCode == 'en' ? 'en_US' : 'km_KM',
                      isExpanded: true,
                      underline: Container(), // Removes the underline
                      icon: Icon(Icons.arrow_downward, color: StyleColor.darkBlue), // Dropdown icon
                      onChanged: ( value) {
                        print("value = ${value}");

                        if(value == 'en_US'){
                          context.setLocale(Locale('en', 'US'));
                          splashServices.changeLocale('en', 'US');
                        }else{
                          context.setLocale(Locale('km', 'KM'));
                          splashServices.changeLocale('km', 'KM');
                        }


                      },
                      items: [
                        {'code': 'en_US', 'flagCode': 'gb', 'name': 'English'},
                        {'code': 'km_KM', 'flagCode': 'kh', 'name': 'ភាសាខ្មែរ'},
                      ].map<DropdownMenuItem<String>>((var value) {
                        return DropdownMenuItem<String>(
                          value: value['code'],
                          child: Row(
                            children: [
                              CountryFlag.fromCountryCode(
                                "${value['flagCode']}",
                                height: 24,
                                width: 24,
                              ),
                              SizedBox(width: 10), // Spacing between flag and text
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

            Center(
              child: Padding(
                padding: EdgeInsets.only(top: 50),
                child: Image.asset(
                  'assets/icon/logo.png',
                  height: 200,
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "អំពីអង្កការ",
              style: StyleText.subTitleDetailBoldStyle,
            ),
            Text(
              "អង្គការលើកស្ទួយវប្បធម៌កួយ គឺជាអង្គការមិនមែនរដ្ឋាភិបាល អព្យាក្រឹតមិនស្វែងរកកម្រៃជាឯកជន មិន ប្រកាន់ពូជសាសន៍ មិនប្រកាន់សាសនា មិនប្រកាន់និន្នាការនយោបាយ "
                  "មិនធ្វើជាឧបករណ៍គណបក្សនយោបាយ ក្នុងនោះមិនផ្តល់ជាសម្ភារៈ ហិរញ្ញវត្ថុ ធនធានមនុស្ស គាំទ្រគណបក្សនយោបាយ "
                  "ឬបេក្ខជន ឬអ្នកគាំទ្រណាមួយ ឡើយ ជាអង្គការដែលបម្រើផលប្រយោជន៍សាធារណៈ។អង្គការលើកស្ទួយវប្បធម៌កួយ "
                  "បានចុះបញ្ជីនៅក្រសួងមហាផ្ទៃនាថ្ងៃទី០៦ ខែមិថុនា ឆ្នាំ២០០៦ និងមាន បេសកកម្មចម្បងៗដូចជាៈ\n "
                  "\tបណ្ដុះបណ្តាលបច្ចេកទេសកសិកម្មតាមគោលការណ៍ធម្មជាតិ ចងក្រងបណ្តាញ និង"
                  " ជួយដល់កសិករជនជាតិដើមភាគតិចយល់ដឹងពីកសិកម្មបែបធម្មជាតិរបស់ដូនតារបស់គាត់ "
                  "ចងក្រងបទពិសោធន៍ ការងារកសិកម្មតំបន់ខ្ពង់រាប និងស្រាវជ្រាវគំនិតទាក់ទងនឹងកសិកម្មថ្មីៗ "
                  "បង្កើនការភ្ញាក់រលឹកផ្សេងៗ ដែលទាក់ទង នឹងសេដ្ឋកិច្ច បរិស្ថាន ធនធានធម្មជាតិ និងអនាម័យ។"
                  " អង្គការលើកស្ទួយវប្បធម៌កួយ ធ្វើការនិងសហការជាមួយរ ដ្ឋាភិបាល អង្គការសង្គមស៊ីវិល ឯកជន "
                  "សហគមន៍មូលដ្ឋាន និងជនជាតិដើមភាគតិចដែលមាននៅក្នុងខេត្តព្រះ វិហារ កំពង់ធំ ក្រចេះ"
                  " ស្ទឹងត្រែង សៀមរាប ឧត្តរមានជ័យ បន្ទាយមានជ័យ បាត់ដំបង និងត្បូងឃ្មុំ។",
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
