import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/RecentSearch.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../style/text_style.dart';
import 'dialog_alert.dart';



class RecentItem extends StatefulWidget {
  final List<RecentModel> list;
  final HomeViewViewModel viewModel;

  RecentItem({Key? key, required this.list, required this.viewModel}) : super(key: key);

  @override
  State<RecentItem> createState() => _RecentItemState();
}

class _RecentItemState extends State<RecentItem> {
  RxBool seeAll = true.obs;

  @override
  Widget build(BuildContext context) {

    return SliverToBoxAdapter(
      child: Column(
        children: [
          Visibility(
            visible: widget.list.isNotEmpty,
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16,top: 12),
                child: Obx(() => TextButton(
                  onPressed: () {
                    if(seeAll.isFalse){
                      showDeleteConfirmationDialog(context,widget.viewModel);
                    }
                    seeAll.value = !seeAll.value;
                  },
                  child: Text(seeAll.value ? "See all" : "Clear all",
                    style: StyleText.see1,
                  ),
                )),

              ),
            ),
          ),

          SizedBox(
            height: 300,
            child: ListView.builder(
              physics: seeAll.value ? const AlwaysScrollableScrollPhysics() : const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(8),
              itemCount: widget.list.length  ,
              itemBuilder: (context, index) {

                final data = widget.list[widget.list.length - 1 - index]; // revers index

                return InkWell(
                  onTap: (){
                    widget.viewModel.input.text = widget.list[index].recent!;
                    widget.viewModel.searchItems(widget.list[index].recent!);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(

                        children: [
                          const Icon(Icons.history),
                          const SizedBox(width: 16,),
                          SizedBox(
                              width: 240,
                              child: Text(data.recent!,style: StyleText.subTitleDetail,)),
                        ],
                      ),

                      IconButton(
                        onPressed: () {
                          widget.viewModel.deleteRecentSearch(widget.list[index]);

                        },
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}