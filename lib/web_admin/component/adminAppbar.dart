import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Auth/viewmodel/profileVM.dart';
import '../controller/adminVM.dart';
import 'dailog_profile.dart';

class AdminAppbar extends StatelessWidget {
  const AdminAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminVM adminVM = Get.put(AdminVM());
    ProfileVM profileVM = Get.put(ProfileVM());

    return Container(
      margin: const EdgeInsets.only(top: 18, left: 18, right: 18),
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
      height: 60,
      child: Row(
        children: [
          const SizedBox(width: 10),
          const Icon(Icons.search, color: Colors.grey),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(left: 10),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  hintStyle: TextStyle(color: Colors.grey),
                ),
                onChanged: (value) {
                  adminVM.filterItems(value);
                },
              ),
            ),
          ),
          TextButton(
              onPressed: () {
                Get.dialog(
                    EditProfileDialog(
                      initialName: profileVM.name.value,
                    ));
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_pin),
                  Obx(() => Text('${profileVM.name}'))
                ],
              ))
        ],
      ),
    );
  }
}
