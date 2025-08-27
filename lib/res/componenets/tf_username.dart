
import 'package:flutter/material.dart';

class TFUsername extends StatelessWidget {
  final TextEditingController emailController;
  const TFUsername({Key? key, required this.emailController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        textInputAction: TextInputAction.next,
        controller: emailController,
        autofillHints: const [AutofillHints.username],
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
            label: const Text('Gmail'),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8))),
      ),
    );
  }
}
