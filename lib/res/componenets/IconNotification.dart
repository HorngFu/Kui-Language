import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';

class ButtonActionNotification extends StatefulWidget {
  final bool showBadges;
  const ButtonActionNotification({Key? key, required this.showBadges}) : super(key: key);

  @override
  State<ButtonActionNotification> createState() => _ButtonActionNotificationState();
}

class _ButtonActionNotificationState extends State<ButtonActionNotification> {


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20,bottom: 20),
      child: Container(
        height: 40,
        width: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color.fromARGB(21, 27, 87, 176)
        ),

        child:  badges.Badge(
          showBadge: widget.showBadges,
          position: badges.BadgePosition.topEnd(top:11, end: 8),
          child: const Icon(Icons.notifications_none,color: Colors.black54,),
        ),

      ),
    );
  }
}