import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/word item.dart';
import '../../res/style/style_color.dart';
import '../../res/style/text_style.dart';
import 'ItemActionsDialog.dart';
class ItemText extends StatelessWidget {
  final ItemModel model;
  final int index;

  const ItemText({super.key, required this.model, required this.index});


  @override
  Widget build(BuildContext context) {
    Color backgroundColor = index.isEven ? StyleColor.darkGrey : Colors.white;
    Color textColor = index.isEven ? Colors.black : Colors.black;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: backgroundColor,
      ),
      padding: const EdgeInsets.all(4),
      margin: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(

            child: Text(
              model.khmer??'',
              style: StyleText.statusComplete,
            ),
          ),
          Expanded(

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(model.Kuy_Main!=null&&model.Kuy_Main!="")
                Text(
                  model.Kuy_Main??'',
                  style: StyleText.statusComplete,
                ),
                if(model.kui_kantuer!=null&&model.kui_kantuer!="")
                Text(
                  model.kui_kantuer??'',
                  style: StyleText.statusComplete,
                ),
                if(model.kui_kantuery!=null&&model.kui_kantuery!="")
                Text(
                  model.kui_kantuery??'',
                  style: StyleText.statusComplete,
                ),

              ],
            ),
          ),
          Expanded(
            child: Text(
              model.english??'',
              style: StyleText.statusComplete,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                model.detailKh??'',
                style: StyleText.statusComplete,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                model.detailEn??'',
                style: StyleText.statusComplete,
              ),
            ),
          ),
          Expanded(
            child: InkWell(
             highlightColor: Colors.white,
              splashColor:Colors.white ,
              focusColor: Colors.white,
              child: Text(
                model.url??'',
                style: StyleText.see1,
              ),
              onTap: () async {
                if (!await launchUrl(Uri.parse(model.url??''),mode:LaunchMode.externalApplication)) {
                throw Exception('Could not launch ${Uri.parse(model.url??'')}');
                }
              },
            ),
          ),
          Expanded(
            flex: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    ItemActionsDialog(item: model).showEditDialog(context);
                  },
                  icon: const Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () {
                    ItemActionsDialog(item: model).showDeleteDialog(context);
                  },
                  icon: const Icon(Icons.delete),
                ),
              ],
            ),
          )

        ],
      ),
    );
  }
}