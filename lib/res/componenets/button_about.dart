import 'package:flutter/material.dart';

class ButtonAbout extends StatelessWidget {

  const ButtonAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20,bottom: 20,left: 10,right: 20),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color.fromARGB(21, 27, 87, 176)
        ),
        child: const Icon(Icons.info_outline,color: Colors.black54,),
      ),
    );
  }
}