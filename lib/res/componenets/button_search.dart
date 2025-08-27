import 'package:flutter/material.dart';

import '../style/style_color.dart';

class ButtonSearch extends StatelessWidget {
  const ButtonSearch({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15,bottom:15,right: 16),
      child: Container(
        alignment: Alignment.center,
        width: 30,
        height: 30,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(80),
            color: StyleColor.white
        ),
        child: const Icon(Icons.search,color: Colors.black54),
      ),
    );
  }
}
