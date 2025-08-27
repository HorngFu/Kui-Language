import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hovering/hovering.dart';
import '../data/response/status.dart';
import '../res/style/text_style.dart';
import '../res/style/style_color.dart';
import '../view/Loaing/waiting_screen.dart';
import 'component/dialog_addword.dart';
import 'component/item_text.dart';
import 'controller/AddItemViewModel.dart';
import 'controller/adminVM.dart';
import 'package:responsive_framework/responsive_framework.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminVM adminVM = Get.put(AdminVM());
    final size = MediaQuery.of(context).size;
    return ResponsiveScaledBox(
      width: size.width,
      autoCalculateMediaQueryData: true,
      child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(16),
      child: Column(

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Data Item',
                style: StyleText.titleDetail,
              ),
              InkWell(
                onTap: () {
                  Get.put(AddItemViewModel()).resetFormAndClearState();
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return ItemModelInputDialog();
                    },
                  );
                },
                child: HoverWidget(
                  hoverChild: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border:
                        Border.all(color: StyleColor.darkBlue, width: 4)),
                    child: Text(
                      "បន្ថែមពាក្យថ្មីៗ",
                      style: StyleText.see1,
                    ),
                  ),
                  onHover: (isHovering) {},
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border:
                        Border.all(color: StyleColor.darkBlue, width: 2)),
                    child: Text(
                      "បន្ថែមពាក្យថ្មីៗ",
                      style: StyleText.see1,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 12,right: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(

                    child: Text(
                      'ភាសាខ្មែរ',
                      style: StyleText.upcoming,
                    )),
                Expanded(

                    child: Text(
                      'ភាសាគួយ',
                      style: StyleText.upcoming,
                    )),
                Expanded(

                    child: Text(
                      'ភាសាអង់គ្លេស',
                      style: StyleText.upcoming,
                    )),
                Expanded(

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'លម្អិតខ្មែរ',
                        style: StyleText.upcoming,
                      ),
                    )),
                Expanded(

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'លម្អិតអង់គ្លេស',
                        style: StyleText.upcoming,
                      ),
                    )),
                Expanded(

                    child: Text(
                      'Url Youtube',
                      style: StyleText.upcoming,
                    )),
                Expanded(
                  flex: 0,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Actions',
                        style: StyleText.upcoming,
                      ),
                    )),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: adminVM.collection.snapshots(),
              builder: (context, snapshot) {

                if (snapshot.hasData) {
                  adminVM.fetchItems(snapshot.data!);

                  return Obx(() {
                    final value = adminVM.fireStoreResponse.value;
                    switch (value.status) {
                      case Status.LOADING:
                        return const Center(child: Text("Loading..."));
                      case Status.COMPLETED:
                        return ListView.builder(
                          itemCount: adminVM.itemWordList.length,
                          itemBuilder: (context, index) {
                            final item = adminVM.itemWordList[index];
                            return ItemText(model: item, index: index);
                          },
                        );
                      case Status.SEARCH:
                        return ListView.builder(
                          itemCount: adminVM.filteredList.length,
                          itemBuilder: (context, index) {
                            final item = adminVM.filteredList[index];
                            return ItemText(model: item, index: index);
                          },
                        );
                      case Status.ERROR:
                        return Center(child: Text(value.message!));
                      default:
                        return const Text("Empty");
                    }
                  });
                }
                return WaitingScreen();


              },
            ),
          )
        ],
      ),
    ),

    );

  }
}
