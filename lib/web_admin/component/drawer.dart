import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hovering/hovering.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import '../controller/adminVM.dart';
import 'dialog_logout.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({Key? key});

  @override
  Widget build(BuildContext context) {

    AdminVM controller = Get.find();


    return ResponsiveScaledBox(
      width: 200,
      child:Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Drawer(
          backgroundColor: Colors.white,
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: <Widget>[
                      DrawerHeader(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Image.asset('assets/icon/logo.png'),
                      ),
                      Obx(() =>
                          buildListTile(
                            title: 'Dashboard',
                            isSelected: controller.drawerList.value == DrawerList.dashboard,
                            onTap: () {
                              controller.select(DrawerList.dashboard);
                            },
                          )),
                      Obx(() =>
                          buildListTile(
                            title: 'About',
                            isSelected: controller.drawerList.value == DrawerList.about,
                            onTap: () {
                              controller.select(DrawerList.about);
                            },
                          )),
                    ],
                  ),
                ),
                InkWell(
                  onTap: (){
                    Get.dialog(LogoutDialog());
                  },
                  child: HoverWidget(
                      child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: StyleColor.red
                    ),
                    margin: EdgeInsets.only(top: 20,bottom: 20),
                    padding: EdgeInsets.only(left: 20,right: 20,top: 8,bottom: 8),
                    child: Text("Logout",style: StyleText.delete,),
                  ),
                      hoverChild: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: StyleColor.darkBlue
                        ),
                        margin: EdgeInsets.only(top: 20,bottom: 20),
                        padding: EdgeInsets.only(left: 20,right: 20,top: 8,bottom: 8),
                        child: Text("Logout",style: StyleText.delete,),
                      ),
                      onHover: (event) {

                      },),
                )
              ],
            ),
          ),

        ),
      ),

    );


  }
  Widget buildListTile({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return HoverWidget(
      hoverChild: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.horizontal(right: Radius.circular(18)),
          color: isSelected ?Colors.grey.withOpacity(0.2):Colors.white,
        ),
        margin: const EdgeInsets.only(right: 12),
        child: ListTile(
          title: Text(title,style: StyleText.hover,),
          selected: isSelected,
          onTap: onTap,
        ),
      ),
      onHover: (isHovering) {

      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.horizontal(right: Radius.circular(18)),
          color: isSelected ?Colors.grey.withOpacity(0.2):Colors.white,
        ),
        margin: const EdgeInsets.only(right: 12),
        child: ListTile(
          title: Text(title,style: StyleText.labelTextStyle,),
          selected: isSelected,
          onTap: onTap,
        ),
      ),
    );
  }
}
