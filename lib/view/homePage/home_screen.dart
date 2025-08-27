import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/response/status.dart';
import '../../res/componenets/CustomBottomNavigationBar.dart';
import '../../res/componenets/SliverList.dart';
import '../../res/componenets/appbar_tittle.dart';
import '../../res/componenets/button_search.dart';
import '../../res/componenets/item_recent.dart';
import '../../res/componenets/the_word_ofday.dart';
import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import '../../utils/routes/routes_name.dart';
import '../Loaing/waiting_screen.dart';
import '../about/about_screen.dart';
import 'controller/home_view_model.dart';

class HomeScreen extends StatelessWidget {
  final HomeViewViewModel viewModel = Get.put(HomeViewViewModel());

  HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Fetch recent items immediately
    viewModel.getItemRecent();

    return Scaffold(
      backgroundColor: StyleColor.lightGrey,
      appBar: AppBar(
        elevation: 3,
        toolbarHeight: 60,
        backgroundColor: StyleColor.lightGrey,
        title: const TitleAppbar(),
        actions: [
          InkWell(
            child: const ButtonSearch(),
            onTap: () {
              Get.toNamed(RoutesName.search);
              viewModel.input.clear();
              viewModel.getItemRecent();
              viewModel.focus.requestFocus();
            },
          ),
        ],
      ),
      body: Obx(() {
        // Reactive selectedIndex
        if (viewModel.selectedIndex.value != 2) {
          return CustomScrollView(
            physics: const NeverScrollableScrollPhysics(),
            slivers: [
              _buildHeaderSection(),
              _buildSliverListBasedOnStatus(),
            ],
          );
        }

        return const About();
      }),
      bottomNavigationBar: CustomBottomNavigationBar(),
    );
  }

  /// Header including TabBar, Word of the Day, and Word List title
  Widget _buildHeaderSection() {
    return Obx(() {
      return SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // TabBar Container
            Container(
              margin: const EdgeInsets.only(top: 12, right: 12, left: 12),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8), color: Colors.white),
              child: TabBar(
                controller: viewModel.tabController,
                indicatorPadding: const EdgeInsets.all(8),
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: viewModel.currentTabIndex.value == 0
                      ? StyleColor.darkBlue
                      : viewModel.currentTabIndex.value == 1
                      ? StyleColor.teal
                      : StyleColor.orange,
                ),
                labelStyle: const TextStyle(color: Colors.white),
                tabs: [
                  Tab(text: tr('kouy')),
                  Tab(text: tr('en')),
                  Tab(text: tr('kh')),
                ],
              ),
            ),

            // Word of the Day Title
            if (viewModel.selectedIndex.value != 1)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 16, right: 12),
                child: Text(tr('wordofday'), style: StyleText.statusSelect),
              ),

            // Saved Words Title
            if (viewModel.selectedIndex.value == 1)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 16, bottom: 4),
                child: Text('Save', style: StyleText.statusSelect),
              ),

            // Word of the Day Widget
            if (viewModel.selectedIndex.value != 1)
              Container(
                height: 90,
                margin: const EdgeInsets.only(top: 8, right: 12, left: 12),
                padding: const EdgeInsets.only(left: 10, right: 10, top: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10), color: Colors.white),
                child: TabBarView(
                  controller: viewModel.tabController,
                  children: [
                    TheWordOfDay(
                      Title: viewModel.getRandom()?.Kuy_Main ?? '',
                      Subtitle: viewModel.getRandom()?.khmer ?? '',
                      Subtitle1: viewModel.getRandom()?.english ?? '',
                    ),
                    TheWordOfDay(
                      Title: viewModel.getRandom()?.english ?? '',
                      Subtitle: viewModel.getRandom()?.Kuy_Main ?? '',
                      Subtitle1: viewModel.getRandom()?.khmer ?? '',
                    ),
                    TheWordOfDay(
                      Title: viewModel.getRandom()?.khmer ?? '',
                      Subtitle: viewModel.getRandom()?.Kuy_Main ?? '',
                      Subtitle1: viewModel.getRandom()?.english ?? '',
                    ),
                  ],
                ),
              ),

            // Word List Title
            if (viewModel.selectedIndex.value != 1)
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 12, bottom: 4),
                child: Text(tr('wordlist'), style: StyleText.statusSelect),
              ),
          ],
        ),
      );
    });
  }

  /// Sliver list / RecentItem based on Firestore response
  Widget _buildSliverListBasedOnStatus() {
    return Obx(() {
      final value = viewModel.fireStoreResponse.value;

      switch (value.status) {
        case Status.LOADING:
          return const SliverToBoxAdapter(child: WaitingScreen());

        case Status.COMPLETED:
          return CustomSliverList(list: value.data, status: value.status);

        case Status.RECENT:
          final list = viewModel.recentList;
          if (list.isEmpty) {
            return const SliverToBoxAdapter(
                child: Center(child: Text("No recent searches")));
          }
          return RecentItem(list: list, viewModel: viewModel);

        case Status.MARK:
          return CustomSliverList(list: value.data);

        case Status.ERROR:
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child:
              Text(value.message.toString(), style: StyleText.statusTrue),
            ),
          );

        default:
          return const SliverToBoxAdapter(child: SizedBox.shrink());
      }
    });
  }
}
