import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../res/style/style_color.dart';
import 'about_web.dart';
import 'component/adminAppbar.dart';
import 'component/drawer.dart';
import 'controller/adminVM.dart';
import 'dashboard.dart';

class Admin extends StatelessWidget {
  const Admin({super.key});

  @override
  Widget build(BuildContext context) {
    AdminVM admin = Get.put(AdminVM());
    return Scaffold(
        backgroundColor: StyleColor.darkGrey,

        body: Row(
          children: [
            const Expanded(flex: 4, child: AdminDrawer()),
            Expanded(
              flex: 20,
              child: Column(
                children: [
                  const AdminAppbar(),
                  Expanded(
                    child: Obx(() {
                        switch(admin.drawerList.value){
                          case DrawerList.dashboard:
                           return const Dashboard();
                          case DrawerList.about:
                            return const AboutWeb();
                          default:
                            return const Text('loading');
                        }

                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
