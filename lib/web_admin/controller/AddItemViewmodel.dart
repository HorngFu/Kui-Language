import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../data/models/word item.dart';
import 'adminVM.dart';

class AddItemViewModel extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final AdminVM adminVM = Get.find<AdminVM>();
  bool isUploading = false;
  RxList<double> uploadProgress = List.filled(3, 0.0).obs;
  RxList<String> keyword = ['Khmer', 'English', 'detailKh', 'detailEn', 'url'].obs;
  RxList<String> keyword1 = ['កួយ', 'កួយន្ទ្រើ', 'កួយន្ទ័រ'].obs;
  RxList<TextEditingController> kouy = List.generate(3, (_) => TextEditingController()).obs;
  RxList<TextEditingController> pronoun = List.generate(3, (_) => TextEditingController()).obs;
  RxList<TextEditingController> pronounEng = List.generate(3, (_) => TextEditingController()).obs;
  RxList<TextEditingController> txt = List.generate(5, (_) => TextEditingController()).obs;
  RxList<String> fileName = List.generate(3, (index) => 'Select voice',).obs;
  RxList<PlatformFile> listFile = List.generate(3, (index) => PlatformFile(name: '', size: 0)).obs;
  RxList indexFile = [].obs;

  void pickAudio(index) async {
    indexFile.add(index);
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'aac', 'ogg', 'flac'],
    );
    if (result != null) {
      PlatformFile file = result.files.single;
      fileName[index] = file.name;
      listFile[index] = file;
    }
  }

  submitForm({ItemModel? item, bool? isUpdate}) async {
    List<String?> downloadURLs = List.filled(3, "");
    for(int i = 0; i< 3; i++){
      downloadURLs[i] = item?.wave[i].url ?? "";
    }

    isUploading = true;
    if (isUpdate ?? false) {
      for (var wave in item!.wave) {
        if (wave.url.isNotEmpty) {
          print(wave.url);
          await _deleteFileFromURL(wave.url);
        }
      }
    }

    List<Future<void>> uploadTasks = [];
    indexFile.forEach((i) {
      print(i);
      final file = listFile[i];
      final storage = FirebaseStorage.instance;
      final ref = storage.ref('audio/${file.name}');
      firebase.UploadTask uploadTask = ref.putData(file.bytes!);
      var task = uploadTask.snapshotEvents
          .listen((firebase.TaskSnapshot snapshot) {
            uploadProgress[i] = snapshot.bytesTransferred / snapshot.totalBytes;
          })
          .asFuture()
          .then((_) async {
            downloadURLs[i] = await ref.getDownloadURL();
          });
      uploadTasks.add(task);
    });

    await Future.wait(uploadTasks);

    final newItem = ItemModel(
      wave: downloadURLs.whereType<String>().map((url) => Wave(url: url)).toList(),
      id: item?.id,
      khmer: txt[0].text,
      english: txt[1].text,
      detailKh: txt[2].text,
      detailEn: txt[3].text,
      url: txt[4].text,
      Kuy_Main: kouy[0].text,
      kui_kantuer:kouy[1].text,
      kui_kantuery:kouy[2].text,
      mark: false,
      isShowSuspension: true,
      suspensionTag: txt[0].text,
      pronoun: [
        Pronoun(pronoun: pronoun[0].text),
        Pronoun(pronoun: pronoun[1].text),
        Pronoun(pronoun: pronoun[2].text),
      ],
      pronounEng: [
        PronounEng(pronounEng: pronounEng[0].text),
        PronounEng(pronounEng: pronounEng[1].text),
        PronounEng(pronounEng: pronounEng[2].text),

      ]
    );

    if (isUpdate ?? false) {
      if (item!.id.isNotEmpty) {
        Get.find<AdminVM>().updateWord(item.id, newItem);
        Get.back();
      }
    } else {
      Get.find<AdminVM>().addNewWord(newItem);
    }
    resetFormAndClearState();
  }

  void resetFormAndClearState() {
    txt.forEach((controller) => controller.clear());
    kouy.forEach((controller) => controller.clear());
    pronoun.forEach((controller) => controller.clear());
    pronounEng.forEach((controller) => controller.clear());
    fileName.fillRange(0, fileName.length, 'Select voice');
    uploadProgress.fillRange(0, uploadProgress.length, 0.0);
    listFile = List.generate(5, (index) => PlatformFile(name: '', size: 0)).obs; // Clear selected files
    indexFile.clear();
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

  @override
  void onClose() {
    super.onClose(); // Call super method
    for (final controller in txt) {
      controller.dispose();
    }
    for (final controller in kouy) {
      controller.dispose();
    }
  }
}
