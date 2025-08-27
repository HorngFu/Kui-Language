import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../utils/routes/routes_name.dart';

class AuthVM extends GetxController {

  var isLoggedIn = false.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  void login(String email, String password,BuildContext context) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      _auth.authStateChanges().listen((user) {
        if (user != null) {
          Navigator.popAndPushNamed(context, RoutesName.adminScreen);
        } else {
          Navigator.popAndPushNamed(context, RoutesName.loginScreen);
        }
      });
      isLoggedIn.value = true;
    } on FirebaseAuthException catch  (error) {
      Get.snackbar('Error', '${error.message}',colorText: Colors.red);
    }
  }


}
