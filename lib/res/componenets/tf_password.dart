import 'package:flutter/material.dart';


class TFPassword extends StatefulWidget {

  final TextEditingController passwordController;
  const TFPassword({Key? key, required this.passwordController}) : super(key: key);
  @override
  State<TFPassword> createState() => _TFPasswordState();
}

class _TFPasswordState extends State<TFPassword> {

   bool visible = false ;
  @override
  Widget build(BuildContext context) {


    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        textInputAction: TextInputAction.done,
        controller: widget.passwordController ,
        autofillHints: const [AutofillHints.password],
        keyboardType: TextInputType.visiblePassword,
        obscureText: visible,
        decoration: InputDecoration(
            suffixIcon: visible
                ? IconButton(
                onPressed: () {
                  setState(() {
                    visible =! visible;
                  });
                },
                icon: const Icon(Icons.visibility))
                : IconButton(
                onPressed: () {
                  setState(() {
                    visible =! visible;
                  });
                },
                icon: const Icon(Icons.visibility_off)),
            label: const Text('Password'),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8))),
      ),
    );
  }
}

