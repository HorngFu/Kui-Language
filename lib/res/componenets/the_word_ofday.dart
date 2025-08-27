
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../style/text_style.dart';

class TheWordOfDay extends StatelessWidget {
  final String Title ;
  final String Subtitle ;
  final String Subtitle1 ;

  const TheWordOfDay({super.key, required this.Title, required this.Subtitle, required this.Subtitle1});

  @override
  Widget build(BuildContext context) {

    final vm = Get.find<HomeViewViewModel>();


    return Obx(() {

      return Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if(vm.currentTabIndex==0)
            Text(Title,style: StyleText.seeAll1,),
            if(vm.currentTabIndex==0)
              Text(Subtitle,style: StyleText.see3,),
            if(vm.currentTabIndex==0)
              Text(Subtitle1,style: StyleText.see2,),



            if(vm.currentTabIndex==1)
              Text(Title,style: StyleText.seeAll2,),
            if(vm.currentTabIndex==1)
              Text(Subtitle,style: StyleText.see1,),
            if(vm.currentTabIndex==1)
              Text(Subtitle1,style: StyleText.see3,),



            if(vm.currentTabIndex==2)
              Text(Title,style: StyleText.seeAll3,),
            if(vm.currentTabIndex==2)
              Text(Subtitle,style: StyleText.see1,),
            if(vm.currentTabIndex==2)
              Text(Subtitle1,style: StyleText.see2,),





          ],
        ),

      );
    });
  }
}
