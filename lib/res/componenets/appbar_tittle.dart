import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../style/text_style.dart';

class TitleAppbar extends StatefulWidget {
  const TitleAppbar({Key? key}) : super(key: key);

  @override
  State<TitleAppbar> createState() => _TitleAppbarState();
}

class _TitleAppbarState extends State<TitleAppbar> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(tr('title'),style: StyleText.labelTextStyle1,),
      ],
    );
  }
}