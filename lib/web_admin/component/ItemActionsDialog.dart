import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/word item.dart';
import '../../res/style/text_style.dart';
import '../controller/AddItemViewModel.dart';
import '../controller/adminVM.dart';
import 'formTextField.dart';

class ItemActionsDialog extends StatelessWidget {
  final ItemModel item;

  ItemActionsDialog({Key? key, required this.item}) : super(key: key);

  final AddItemViewModel vm = Get.put(AddItemViewModel());

  void showEditDialog(BuildContext context) {
    vm.txt[0].text = item.khmer ?? '';
    vm.txt[1].text = item.english ?? '';
    vm.txt[2].text = item.detailKh ?? '';
    vm.txt[3].text = item.detailEn ?? '';
    vm.txt[4].text = item.url ?? '';
    for (int i = 0; i < vm.kouy.length; i++) {

      switch (i) {
        case 0:
          vm.kouy[i].text = item.Kuy_Main ?? '';
          vm.pronoun[i].text = item.pronoun[i].pronoun;
          vm.pronounEng[i].text = item.pronounEng[i].pronounEng;
          break;
        case 1:
          vm.kouy[i].text = item.kui_kantuer ?? '';
          vm.pronoun[i].text = item.pronoun[i].pronoun;
          vm.pronounEng[i].text = item.pronounEng[i].pronounEng;
          break;
        case 2:
          vm.kouy[i].text = item.kui_kantuery ?? '';
          vm.pronoun[i].text = item.pronoun[i].pronoun;
          vm.pronounEng[i].text = item.pronounEng[i].pronounEng;
          break;
        default:
          break;
      }
    }

    double screenHeight = MediaQuery.of(context).size.height;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Item', style: StyleText.labelTextStyle),
          content: Container(
            // Consider adjusting height based on the content or screen size
            height: screenHeight * 0.8, // Example to adjust height dynamically
            width: 600, // Consider adjusting width as well based on screen size
            child: SingleChildScrollView(
              child: Form(
                key: vm.formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: <Widget>[
                    _buildTextFieldsSection(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: vm.txt[4],
                        keyboardType: TextInputType.multiline,
                        maxLines: null,
                        decoration: InputDecoration(labelText: 'Url YouTube',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)
                          ),
                        ),
                        onFieldSubmitted: (value) => vm.submitForm(item:item,isUpdate: true),
                      ),
                    ),
                    _buildAudioFieldsSection(),
                  ],
                ),
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: (){
                vm.submitForm(item:item,isUpdate: true);
              },
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }
  Widget _buildTextFieldsSection() {
    // This function builds the text fields section
    return ListView.builder(
      itemCount: 4,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(), // Prevent scrolling
      itemBuilder: (context, index) {
        return Obx(() => FormTextField(
          controller: vm.txt[index],
          labelText: vm.keyword[index],
          buttonLabel: null,
          isMultiline: true,
          onFieldSubmitted: (p0) {
            vm.submitForm(item:item,isUpdate: true);
          },
          onButtonPressed: () {}, index: index,
        ));
      },
    );
  }

  Widget _buildAudioFieldsSection() {
    return ListView.builder(
      itemCount: 3,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(), // Prevent scrolling
      itemBuilder: (context, index) {
        return Obx(() => FormTextField(
          controller: vm.kouy[index],
          labelText: vm.keyword1[index],
          buttonLabel: vm.fileName[index],
          pronoun: vm.pronoun[index],
          pronounEng: vm.pronounEng[index],
          isMultiline: true,
          onFieldSubmitted: (p0) {
            vm.submitForm(item:item,isUpdate: true);
          },
          onButtonPressed: () {
            vm.pickAudio(index);
          }, index: index,
        ));
      },
    );
  }






  void showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Item'),
          content: const Text('Are you sure you want to delete this item?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Get.find<AdminVM>().deleteWord(item);
                Navigator.pop(context);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // This build method can be empty since you only need the showEditDialog and showDeleteDialog methods
    return const SizedBox();
  }
}
