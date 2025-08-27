
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Auth/viewmodel/profileVM.dart';

class EditProfileDialog extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController passwordController = TextEditingController();


  EditProfileDialog({required String initialName})
      : nameController = TextEditingController(text: initialName);


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Profile'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(labelText: 'Name'),
          ),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(labelText: 'New Password'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            ProfileVM profileVM = Get.find();
            profileVM.updateProfile(
              nameController.text,
              passwordController.text,
            );
            Get.back();
          },
          child: Text('Save'),
        ),
      ],
    );
  }
}
