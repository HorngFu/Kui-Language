import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../res/style/text_style.dart';
import '../controller/AddItemViewModel.dart';
import 'formTextField.dart';

class ItemModelInputDialog extends StatelessWidget {
  final AddItemViewModel vm = Get.put(AddItemViewModel());

  ItemModelInputDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Adjust the dialog size based on the screen size, if necessary
    double screenHeight = MediaQuery.of(context).size.height;

    return AlertDialog(
      title: Text('Add Item', style: StyleText.labelTextStyle),
      content: Container(
        // Consider adjusting height based on the content or screen size
        height: screenHeight * 0.8, // Example to adjust height dynamically
        width: 700, // Consider adjusting width as well based on screen size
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
                    onFieldSubmitted: (value) => vm.submitForm(),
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
          onPressed: () {
            vm.submitForm();
          },
          child: Text('Save'),
        ),
      ],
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
            vm.submitForm();
          },
          onButtonPressed: () {}, index: index,
        ));
      },
    );
  }

  Widget _buildAudioFieldsSection() {
    // This function builds the audio fields section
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
            vm.submitForm();
          },
          onButtonPressed: () {
            vm.pickAudio(index);
          }, index: index,
        ));
      },
    );
  }
}
