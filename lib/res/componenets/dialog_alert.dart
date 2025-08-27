

import 'package:flutter/material.dart';

import '../../view/homePage/controller/home_view_model.dart';
import '../style/text_style.dart';

Future<void> showDeleteConfirmationDialog(BuildContext context,HomeViewViewModel viewModel) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0), // Adjust the radius as needed
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        title: Row(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Image.asset('assets/images/img.png', width: 32, height: 32), // Replace with your image asset
            ),
            const SizedBox(width: 8),
            Text('បញ្ជាក់!',style: StyleText.titleStyle,),
          ],
        ),
        content: Text('តើអ្នកប្រាកដថាចង់លុបទាំងអស់មែនទេ?',style: StyleText.subTitleStyle,),
        actions: <Widget>[
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text('បោះបង់',style: StyleText.subTitleStyle,),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: (){
              viewModel.clearRecentItems();
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text('លុប',style: StyleText.delete,),
          ),
        ],
      );
    },
  );
}




