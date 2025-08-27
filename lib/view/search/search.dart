import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/response/status.dart';
import '../../res/componenets/SliverList.dart';
import '../../res/componenets/item_recent.dart';
import '../../res/componenets/tf_search.dart';
import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import '../homePage/controller/home_view_model.dart';

class Search extends StatelessWidget {
  late final HomeViewViewModel viewModel = Get.find();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: () async {
        viewModel.stopSearch();
        Navigator.pop(context);
        return false; // Prevents the default back button behavior
      },
      child: Scaffold(
        backgroundColor: StyleColor.lightGrey,
        appBar: AppBar(
          elevation: 3,
          toolbarHeight: 60,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
              viewModel.stopSearch();
            },
            icon: Icon(
              Icons.arrow_back_outlined,
              color: Colors.black54,
            ),
          ),
          backgroundColor: StyleColor.lightGrey,
          title: Container(
            margin: const EdgeInsets.only(top: 10),
            width: size.width / 1.3,
            child: TFSearch(),
          ),
        ),
        body: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.zero,
              sliver: Obx(() {
                final value = viewModel.fireStoreResponse.value;

                switch (value.status) {
                  case Status.SEARCH:
                    return CustomSliverList(
                      status: value.status,
                      list: value.data,
                    );
                  case Status.RECENT:
                    return RecentItem(
                      list: viewModel.recentList,
                      viewModel: viewModel,
                    );
                  case Status.ERROR:
                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          value.message.toString(),
                          style: StyleText.statusTrue,
                        ),
                      ),
                    );
                  default:
                    return SliverToBoxAdapter(
                      child: Text(" "),
                    );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
