
import 'package:azlistview/azlistview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/word item.dart';
import '../../data/response/status.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../style/style_color.dart';
import 'list_word_item.dart';
import 'alphabet.dart';

class CustomSliverList extends StatelessWidget {
  final List<ItemModel> list;
  final  Status? status ;
  String? pronoun;

   CustomSliverList({Key? key, required this.list, this.status,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size  = MediaQuery.of(context).size;

    final controller = Get.put(HomeViewViewModel());

    return SliverToBoxAdapter(
      child:Obx((){

          return SizedBox(
            height: controller.selectedIndex==0?size.height/1.9:size.height/1.5,
            child: AzListView(
              padding: EdgeInsets.only(bottom: 30),
              indexBarData: controller.getIndexBarData(list),
              physics:  const AlwaysScrollableScrollPhysics(),
              itemScrollController: controller.controller,
              data: list,
              itemCount: list.length,
              indexBarOptions: IndexBarOptions(
                needRebuild: true,
                ignoreDragCancel: true,
                indexHintChildAlignment: Alignment.center,
                downTextStyle: const TextStyle(fontSize: 12, color: Colors.white),
                downItemDecoration: BoxDecoration(shape: BoxShape.circle, color: StyleColor.darkBlue),
                indexHintWidth: 140 / 2,
                indexHintHeight: 140 / 2,
              ),
              itemBuilder: (BuildContext context, int index) {
                return  ItemWord(index:index,status : status,model: list[index], searchTerm: controller.input.text);

              },
              indexBarAlignment: Alignment.centerRight,
              indexBarWidth: 30,
              indexHintBuilder: (context, tag) {
                controller.scrollToIndex(tag,list);
                return AlphabetText(tag: tag);
              },

            ),
          );
        }
      )
    );



  }
}


