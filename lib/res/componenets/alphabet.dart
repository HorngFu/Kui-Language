
import 'package:flutter/material.dart';

import '../style/text_style.dart';

class AlphabetText extends StatelessWidget {
  final String tag;
  const AlphabetText({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.only(left: 16, right: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black54,
      ),
      child: Text(
        tag,
        style: StyleText.loginButton,
      ),
    );
  }
}
