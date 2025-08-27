
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../res/style/style_color.dart';
import '../controller/AddItemViewModel.dart';

class FormTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextEditingController? pronoun;
  final TextEditingController? pronounEng;
  final String labelText;
  final bool isMultiline;
  final Function(String)? onFieldSubmitted;
  final String? buttonLabel;
  final VoidCallback? onButtonPressed;
  final int index ;

  const FormTextField({
    Key? key,
    required this.controller,
    required this.labelText,
    this.isMultiline = false,
    this.onFieldSubmitted,
    this.buttonLabel,
    this.onButtonPressed,
    required this.index,
    this.pronoun,
    this.pronounEng,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    // Determine if the button should be included based on whether buttonLabel and onButtonPressed are provided
    bool includeButton = buttonLabel != null && onButtonPressed != null;

    return includeButton ? _buildWithButton(context) : _buildSimpleField(context);
  }

  Widget _buildSimpleField(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: isMultiline ? TextInputType.multiline : TextInputType.text,
        maxLines: isMultiline ? null : 1,
        decoration: InputDecoration(labelText: labelText,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8)
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '$labelText is required';
          }
          return null;
        },
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }

  Widget _buildWithButton(BuildContext context) {
    final  vm = Get.find<AddItemViewModel>();
    return Row(
      children: [
        Expanded(
          flex: 10,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                        labelText: labelText,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)
                      ),


                    ),
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Expanded(
                  child: TextFormField(
                    controller: pronoun,
                    decoration: InputDecoration(
                      labelText: "Pronoun khmer",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)
                      ),


                    ),
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Expanded(
                  child: TextFormField(
                    controller: pronounEng,
                    decoration: InputDecoration(
                      labelText: "Pronoun english",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)
                      ),

                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: InkWell(
            onTap: onButtonPressed!,
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: StyleColor.lightGrey
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(buttonLabel!,maxLines: 1,overflow: TextOverflow.ellipsis)),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.file_upload),
                      ),
                    ],
                  ),
                 Obx(() =>  LinearProgressIndicator(
                   value: vm.uploadProgress.value[index],
                 ))
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
