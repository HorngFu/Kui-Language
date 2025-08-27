

import 'package:flutter/material.dart';

import '../../res/style/style_color.dart';

class WaitingScreen extends StatelessWidget {
  const WaitingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: StyleColor.darkBlue,
      ),
    );
  }
}
