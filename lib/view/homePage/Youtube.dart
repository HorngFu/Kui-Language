
import 'package:Kui_Dictionary/view/homePage/youtube_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class Youtube extends StatelessWidget {
  const Youtube({super.key});

  @override
  Widget build(BuildContext context) {
    final youtube = Get.find<YoutubeViewModel>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back)),
      ),
      body: YoutubePlayerScaffold(
        controller: youtube.controller,
        aspectRatio: 16 / 9,
        builder: (context, player) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              player,
              Padding(
                padding: const EdgeInsets.all(14.0),
                child: Image.asset('assets/icon/logo.png',height: 200,),
              ),

            ],
          );
        },
      ),
    );
  }
}
