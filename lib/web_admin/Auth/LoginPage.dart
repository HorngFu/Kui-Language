import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../res/componenets/btn_login.dart';
import '../../res/componenets/tf_password.dart';
import '../../res/componenets/tf_username.dart';
import '../../res/style/text_style.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  ValueNotifier obsecurePassword = ValueNotifier(true);

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    obsecurePassword.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.only(left: size.width/8,right: size.width/8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: ClipRRect(
                    child: Image.asset(
                      'assets/icon/logo.png',
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(16),
                        child: Text(
                          "ចូល",
                          style: StyleText.titleLogin,
                        ),
                      ),
                      TFUsername(
                        emailController: emailController,
                      ),
                      TFPassword(
                        passwordController: passwordController,
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 16, bottom: 32),
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Forgot Password ?",
                          style: StyleText.forgotPass,
                        ),
                      ),
                      BTNLogin(
                        emailController: emailController,
                        passwordController: passwordController,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
