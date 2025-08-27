import 'package:Kui_Dictionary/res/componenets/playVideo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../data/models/RecentSearch.dart';
import '../../data/models/word item.dart';
import '../../data/response/status.dart';
import '../../utils/routes/routes_name.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../../view/homePage/youtube_viewmodel.dart';
import '../../web_admin/controller/AddItemViewModel.dart';
import '../style/text_style.dart';
import 'KuiWidget.dart';
import 'note_text.dart';

class ItemWord extends StatelessWidget {
  final ItemModel model;
  final String searchTerm;
  final Status? status;
  final int index;

  ItemWord({
    Key? key,
    required this.index,
    required this.model,
    required this.searchTerm,
    this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = Get.find<HomeViewViewModel>();
    final youtube = Get.put(YoutubeViewModel());

    return Obx(() {
      return ExpansionTile(
        onExpansionChanged: (value) {
          if (status == Status.SEARCH) {
            if (viewModel.currentTabIndex == 0) {
              viewModel.saveRecentSearch(RecentModel(recent: model.Kuy_Main));
            } else if (viewModel.currentTabIndex == 1) {
              viewModel.saveRecentSearch(RecentModel(recent: model.english));
            } else {
              viewModel.saveRecentSearch(RecentModel(recent: model.khmer));
            }
          }
        },
        backgroundColor: Colors.white,
        childrenPadding: EdgeInsets.all(14),
        collapsedBackgroundColor: Colors.white60,
        expandedAlignment: Alignment.topLeft,
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        maintainState: true,
        children: [
          KuiWidget(
            model: model,
            searchTerm: searchTerm,
            pronoun: model.pronoun,
            pronounEng: model.pronounEng,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(viewModel.currentTabIndex==0)
                    Text(model.khmer??'',style: StyleText.see3,),
                  if(viewModel.currentTabIndex==0)
                    Text(model.english??'',style: StyleText.see2,),

                  if(viewModel.currentTabIndex==1)
                    Text(model.Kuy_Main??'',style: StyleText.see1,),
                  if(viewModel.currentTabIndex==1)
                    Text(model.khmer??'',style: StyleText.see3,),


                  if(viewModel.currentTabIndex==2)
                    Text(model.Kuy_Main??'',style: StyleText.see1,),
                  if(viewModel.currentTabIndex==2)
                    Text(model.english??'',style: StyleText.see3,),
                ],
              ),

              if (model.url != null && model.url != "")
                Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                      onTap: () {
                        Get.toNamed(RoutesName.youtube);
                        print(model.url);
                        youtube.play(model.url ?? "");
                      },
                      child: ButtonPlayVideo()),
                ),

            ],
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(model.detailKh ?? ''),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(model.detailEn ?? ''),
          )
        ],
        title: Container(
          height: 20,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (viewModel.currentTabIndex == 0)
                Expanded(
                  child: Text.rich(
                    status == Status.SEARCH
                        ? NoteText.highlightSearchText(
                            model.Kuy_Main ?? "",
                            searchTerm,
                          )
                        : TextSpan(
                            text: model.Kuy_Main ?? "",
                          ),
                    style: StyleText.see1,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              if (viewModel.currentTabIndex == 1)
                Expanded(
                  child: Text.rich(
                    status == Status.SEARCH
                        ? NoteText.highlightSearchText(
                            model.english ?? "",
                            searchTerm,
                          )
                        : TextSpan(
                            text: model.english ?? "",
                          ),
                    style: StyleText.see2,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              if (viewModel.currentTabIndex == 2)
                Expanded(
                  child: Text.rich(
                    status == Status.SEARCH
                        ? NoteText.highlightSearchText(
                            model.khmer ?? "",
                            searchTerm,
                          )
                        : TextSpan(
                            text: model.khmer ?? "",
                          ),
                    style: StyleText.see3,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              InkWell(
                onTap: () {
                  if (model.mark) {
                    viewModel.deleteItemFromMark(model);
                  } else {
                    viewModel.saveItemToMark(model);
                  }
                },
                child: model.mark
                    ? SvgPicture.asset('assets/icon/start_mark.svg')
                    : SvgPicture.asset('assets/icon/start_unmarked.svg'),
              )
            ],
          ),
        ),
      );
    });
  }
}
