import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/word item.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../../web_admin/controller/AddItemViewModel.dart';
import '../../web_admin/controller/adminVM.dart';
import '../style/text_style.dart';
import 'note_text.dart';

class KuiWidget extends StatelessWidget {
  final ItemModel model;
  final String searchTerm;
  final  List<Pronoun>? pronoun;
  final  List<PronounEng>? pronounEng;


  KuiWidget(
      {required this.model, required this.searchTerm,this.pronoun, this.pronounEng, });

  @override
  Widget build(BuildContext context) {
    final viewModel = Get.find<HomeViewViewModel>();
    Get.put(AdminVM());
    List<String?> labels = [
      model.Kuy_Main,
      model.kui_kantuer,
      model.kui_kantuery,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: labels.asMap().entries.map((entry) {
        int idx = entry.key;
        String? label = entry.value;
        String urlWave = model.wave.length > idx ? model.wave[idx].url : '';
        String pronouns = model.pronoun.length > idx ? model.pronoun[idx].pronoun : '';
        String pronounsEng = model.pronounEng.length > idx ? model.pronounEng[idx].pronounEng : '';
        String kouy =  viewModel.keyword1[idx];
        return label != null && label.isNotEmpty
            ? _buildRow(label, searchTerm, urlWave, viewModel,pronouns,kouy,pronounsEng,idx)
            : Container();
      }).toList(),
    );
  }

  Widget _buildRow(String text, String searchTerm, String urlWave, HomeViewViewModel viewModel, String pronouns, String kouy,String pronounEng, int idx) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          if (urlWave != "")
            InkWell(
              onTap: () => viewModel.playAudio(urlWave, idx),
              child: Obx(() {
                return Icon(
                  viewModel.currentlyPlayingIndex.value == idx
                      ? Icons.stop
                      : Icons.volume_up,
                  color: Colors.black54,
                );
              }),
            ),
          if (urlWave == "")
            SizedBox(
              width: 24,
            ),
          SizedBox(width: 8),
          Expanded(
            child: Text.rich(

              TextSpan(
                children: [
                  TextSpan(
                    text: "${text} ",
                    style: StyleText.see1,
                  ),

                  TextSpan(
                    text: "${kouy} ",
                    style: StyleText.subTitleDetail,
                  ),

                  // NoteText.highlightSearchText(text, searchTerm),

                ]
              ),


            ),
          ),
          Expanded(
            child: Text.rich(

              TextSpan(
                  children: [
                    TextSpan(
                      text: pronounEng,
                      style: StyleText.pronounEng,
                    ),
                    TextSpan(
                      text: "\n${pronouns}",
                      style: StyleText.titleStyle2,
                    ),

                  ]
              ),


            ),
          ),

        ],
      ),
    );
  }
}
