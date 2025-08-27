import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/RecentSearch.dart';
import '../../view/homePage/controller/home_view_model.dart';
import '../style/text_style.dart';

class TFSearch extends StatelessWidget {
  const TFSearch({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeViewViewModel viewModel = Get.find();

    return StreamBuilder<String>(
      stream: viewModel.inputTextStream,
      initialData: viewModel.input.text,
      builder: (context, snapshot) {
        final inputText = snapshot.data ?? '';

        return Container(
          height: 40,
          padding: const EdgeInsets.only(left: 16),
          margin: const EdgeInsets.only(bottom: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey[200],
          ),
          child: TextField(
            autofocus: true,
            focusNode: viewModel.focus,
            textInputAction: TextInputAction.search,
            controller: viewModel.input,
            cursorColor: Colors.grey,
            onChanged: (value) {
              if (value.isNotEmpty) {
                viewModel.searchItems(value);
              } else {
                viewModel.getItemRecent();
              }
            },
            decoration: InputDecoration(
              hintText: "Search",
              contentPadding: EdgeInsets.only(bottom: 4),
              hintStyle: StyleText.see1,
              suffixIcon: Visibility(
                visible: inputText.isNotEmpty,
                child: GestureDetector(
                  onTap: () {
                    viewModel.input.clear();
                    viewModel.getItemRecent();
                  },
                  child: const Icon(
                    Icons.close,
                    size: 26,
                    color: Colors.grey,
                  ),
                ),
              ),
              disabledBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
            onSubmitted: (value) {
              if (value.isNotEmpty) {
                viewModel.saveRecentSearch(RecentModel(recent: value));
                viewModel.searchItems(value);
              }
            },
          ),
        );
      },
    );
  }
}
