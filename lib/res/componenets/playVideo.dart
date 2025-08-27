
import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../style/style_color.dart';
import '../style/text_style.dart';

class ButtonPlayVideo extends StatelessWidget {
  const ButtonPlayVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(

      height: 28,
      width: 72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: StyleColor.red
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: SvgPicture.asset('assets/icon/video.svg',height: 20,),
          ),
          Text("Video",style: StyleText.delete,)
        ],
      ),
    );
  }
}
