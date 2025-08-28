import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../utils/routes/routes_name.dart';


class ProfileVM extends GetxController {
  var name = ''.obs;
  var email = ''.obs;

  @override
  void onInit() {
    currentUser();
    super.onInit();
  }


  final FirebaseAuth _auth = FirebaseAuth.instance;

  void updateProfile(String newName, String newPassword) async {
    try {
      User? user = _auth.currentUser;
      if (user != null) {

        // Update password if newPassword is not empty
        if (newPassword.isNotEmpty) {
          await user.updatePassword(newPassword);
        }

        // Update displayName (name)
        await user.updateDisplayName(newName);

        // Update locally stored profile data
        name.value = newName;
        // Show success message
        Get.snackbar('Success', 'Profile updated successfully');
      }
    } catch (error) {
      // Show error message
      Get.snackbar('Error', error.toString());
    }
  }

  Future<User?> currentUser() async {
    final user = await _auth.currentUser;
     name.value = user?.displayName??'';
     email.value = user?.email??'';
     return null;
  }

  void logout(BuildContext context) async {
    await _auth.signOut();
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        Navigator.popAndPushNamed(context, RoutesName.adminScreen);
      } else {
        Navigator.popAndPushNamed(context, RoutesName.loginScreen);
      }
    });
  }
}