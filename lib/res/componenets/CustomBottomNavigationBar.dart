import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../style/text_style.dart';
import '../style/style_color.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = Get.find<HomeViewViewModel>();

    return Obx(() => BottomNavigationBar(
      iconSize: 24,
      currentIndex: viewModel.selectedIndex.value,
      backgroundColor: Colors.white,
      selectedLabelStyle: StyleText.statusTrue,
      fixedColor: StyleColor.darkBlue,
      unselectedItemColor: StyleColor.lightGrey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      onTap:(value) {
        viewModel.input.clear(); // Clear the search input field
        if (value == 0) {
          viewModel.selectedIndex.value = value;
          viewModel.getAllList();
        } else if (value == 1) {
          viewModel.selectedIndex.value = value;
          viewModel.getItemFromMark();
        } else {
          viewModel.selectedIndex.value = value;
        }
      },
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(
          activeIcon: SvgPicture.asset('assets/icon/home_selected.svg', height: 24),
          icon: SvgPicture.asset('assets/icon/home_unselected.svg', height: 24),
          label: tr('glossary'),
        ),
        BottomNavigationBarItem(
          activeIcon: SvgPicture.asset('assets/icon/bookmark.svg', height: 24),
          icon: SvgPicture.asset('assets/icon/bookUnmark.svg', height: 24),
          label: tr('mark'),
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/icon/logo.png', height: 28),
          label: tr('about'),
        ),
      ],
    ));
  }
}
