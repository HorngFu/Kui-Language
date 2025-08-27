
import 'package:get/get.dart';
import 'package:youtube_parser/youtube_parser.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class YoutubeViewModel extends GetxController{

  late YoutubePlayerController _controller;
  get  controller => _controller;

  @override
  void onInit() {
    _controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showControls: true,
        mute: false,
        showFullscreenButton: true,
        loop: false,
      ),
    );
    super.onInit();
  }

  play(String url ){
     _controller = YoutubePlayerController.fromVideoId(
      videoId: getIdFromUrl(url)??'',
      autoPlay: true,
      params: const YoutubePlayerParams(showFullscreenButton: true),
    );
  }




}