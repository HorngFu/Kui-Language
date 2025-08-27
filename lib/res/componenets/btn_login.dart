import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import '../../utils/General_utils.dart';
import '../../web_admin/Auth/viewmodel/authVM.dart';
import '../style/text_style.dart';
import '../style/style_color.dart';

class BTNLogin extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const BTNLogin({Key? key, required this.emailController, required this.passwordController}) : super(key: key);
  @override
  Widget build(BuildContext context) {

    final AuthVM authVM = Get.put(AuthVM());


    return Container(
      padding: const EdgeInsets.only(left: 40, right: 40),
      child: InkWell(
        child: Container(
          height: 50,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: StyleColor.darkBlue),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Login",
                style: StyleText.loginButton,
              ),
            ],
          ),
        ),
        onTap: () {
          TextInput.finishAutofillContext();
          if (emailController.text.isEmpty) {
            Utils.flushBarErrorMessage('Email can\'t be empty', context);
          } else if (passwordController.text.isEmpty) {
            Utils.flushBarErrorMessage('Password can\'t be empty', context);
          } else if (passwordController.text.length < 6) {
            Utils.flushBarErrorMessage('Password should be 6 digits', context);
          } else {
            authVM.login(emailController.text, passwordController.text,context);
          }
        },
      ),
    );
  }
}

