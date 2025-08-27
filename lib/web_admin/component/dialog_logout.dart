
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../Auth/viewmodel/profileVM.dart';

class LogoutDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    ProfileVM profileVM = Get.put(ProfileVM());

    return AlertDialog(
      title: Text('Logout'),
      content: Text('Are you sure you want to log out?'),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            profileVM.logout(context);
          },
          child: Text('Logout'),
        ),
      ],
    );
  }
}
