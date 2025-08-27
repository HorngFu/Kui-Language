
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/word item.dart';
import '../../data/response/api_response.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase;


enum DrawerList { dashboard, user, about }

class AdminVM extends GetxController {
  final Rx<ApiResponse> fireStoreResponse = ApiResponse.loading().obs;
  final collection = FirebaseFirestore.instance.collection('Items');
  var drawerList = DrawerList.dashboard.obs;
  var itemWordList = <ItemModel>[].obs;
  List<ItemModel> filteredList = [];

  void fetchItems(QuerySnapshot<Map<String, dynamic>> snapshot) {
    fireStoreResponse.value = ApiResponse.loading();
    try {
      // Directly check if the snapshot contains any documents
      if (snapshot.docs.isNotEmpty) {
        List<ItemModel> items = snapshot.docs.map((doc) {
          // Extract the document data
          Map<String, dynamic> data = doc.data();

          List<Wave> waves = [];
          if (data['wave'] != null) {
            waves = List.from(data['wave']).map((waveMap) => Wave.fromJson(Map<String, dynamic>.from(waveMap))).toList();
          }

          List<Pronoun> pronoun = [];
          if (data['pronoun'] != null) {
            pronoun = List.from(data['pronoun']).map((pronouns) => Pronoun.fromJson(Map<String, dynamic>.from(pronouns))).toList();
          }

          List<PronounEng> pronounEng = [];
          if (data['pronounEng'] != null) {
            pronounEng = List.from(data['pronounEng']).map((pronouns) => PronounEng.fromJson(Map<String, dynamic>.from(pronouns))).toList();
          }



          // Construct ItemModel instances
          return ItemModel(
            id: data["id"],
            khmer: data["khmer"],
            Kuy_Main: doc["Kuy_Main"],
            kui_kantuer: doc["kui_kantuer"],
            kui_kantuery: doc["kui_kantuery"],
            english: data['english'],
            detailKh: data["detailKh"],
            detailEn: data["detailEn"],
            url: data['url'],
            wave: waves,
            pronoun: pronoun,
            pronounEng: pronounEng,
            mark: data['mark'] ?? false,
            isShowSuspension: true,
            suspensionTag: data['suspensionTag'],
          );
        }).toList();

        itemWordList.assignAll(items);
        fireStoreResponse.value = ApiResponse.allWord(itemWordList);
      } else {
        fireStoreResponse.value = ApiResponse.error("Data Empty");
      }
    } catch (error) {
      fireStoreResponse.value = ApiResponse.error("Error fetching data: $error");
    }
  }




  void filterItems(String query) {
    if(query.isNotEmpty){
      filteredList = itemWordList.where((item) =>
      item.khmer!.toLowerCase().contains(query.toLowerCase()) || item.Kuy_Main!.toLowerCase().contains(query.toLowerCase())||
          item.english!.toLowerCase().contains(query.toLowerCase())).toList();

      if(filteredList.isNotEmpty){
        fireStoreResponse(ApiResponse.search(filteredList));
      }else{
        fireStoreResponse(ApiResponse.error('No results found'));
      }
    }else{
      if (itemWordList.isNotEmpty) {
        fireStoreResponse.value = ApiResponse.allWord(itemWordList);
      }else{
        fireStoreResponse.value = ApiResponse.error("Data Empty");
      }
    }
  }
  void select(DrawerList value) {
    drawerList.value = value;
  }
  void addNewWord(ItemModel items) {
    FirebaseFirestore.instance.collection('Items').doc(items.id).set(items.toJson()).then((docRef) {
      Get.snackbar('Success', 'Item added successfully',colorText: Colors.white);
    }).catchError((error) {
      Get.snackbar('Error', 'Failed to add item: $error',colorText: Colors.red);
    });
  }
  Future<void> deleteWord(ItemModel item) async {
    try {
      // Ensure all wave files are deleted before proceeding to delete the Firestore document
      for (Wave wave in item.wave) {
        if (wave.url.isNotEmpty) {
          await _deleteFileFromURL(wave.url);
        }
      }

      // If all files are successfully deleted, delete the Firestore document
      await FirebaseFirestore.instance.collection('Items').doc(item.id).delete();

      // Optionally, show a success message
      Get.snackbar('Success', 'Item deleted successfully', colorText: Colors.green);
    } catch (error) {
      Get.snackbar('Error', 'Failed to delete item: $error', colorText: Colors.red);
    }
  }
  void updateWord(String id, ItemModel items) {
    FirebaseFirestore.instance.collection('Items').doc(id).update(items.toJsonUpdate()).then((_) {
      Get.snackbar('Success', 'Item updated successfully',colorText:Colors.white);
    }).catchError((error) {
      Get.snackbar('Error', 'Failed to update item: $error',colorText: Colors.red);
    });
  }

  Future<void> _deleteFileFromURL(String fileUrl) async {
    firebase.FirebaseStorage storage = firebase.FirebaseStorage.instance;
    try {
      firebase.Reference ref = storage.refFromURL(fileUrl);
      await ref.delete();
      print("File deleted successfully");
    } catch (e) {
      print(e);
    }
  }


}