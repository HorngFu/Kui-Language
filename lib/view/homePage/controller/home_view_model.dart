  import 'dart:async';
  import 'dart:convert';
  import 'dart:io';
  import 'dart:math';
  import 'package:audioplayers/audioplayers.dart';
  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:easy_localization/easy_localization.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_tts/flutter_tts.dart';
  import 'package:path_provider/path_provider.dart';
  import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
  import '../../../data/models/RecentSearch.dart';
  import '../../../data/models/word item.dart';
  import 'package:get/get.dart';
  import 'package:shared_preferences/shared_preferences.dart';
  import '../../../data/response/api_response.dart';
  import '../../../data/response/status.dart';
  import '../../../web_admin/controller/AddItemViewModel.dart';

  class HomeViewViewModel extends GetxController
      with GetSingleTickerProviderStateMixin {
    late TabController tabController;
    RxInt currentTabIndex = 0.obs; // Add this line to track the current tab index
    final Rx<ApiResponse> fireStoreResponse = ApiResponse.loading().obs;
    final Rx<TtsState> ttsStateKh = TtsState.stopped.obs;
    final Rx<TtsState> ttsStateEn = TtsState.stopped.obs;
    List<ItemModel> itemWordList = [];
    List<ItemModel> filteredList = [];
    List<ItemModel> markList = [];
    List<RecentModel> recentList = [];
    Rx<int> selectedIndex = 0.obs;
    FlutterTts flutterTts = FlutterTts();
    final item = FirebaseFirestore.instance.collection('Items');
    final input = TextEditingController();
    late StreamController<String> _inputTextController;
    ItemScrollController controller = ItemScrollController();
    Stream<String> get inputTextStream => _inputTextController.stream;
    late FocusNode focus;

    final AudioPlayer _audioPlayer = AudioPlayer();
    final Rxn<int> _currentlyPlayingIndex =
    Rxn<int>(); // Track the currently playing index

    get currentlyPlayingIndex => _currentlyPlayingIndex;

    get keyword1 => Get.put(AddItemViewModel()).keyword1;

    Random random = Random();

    @override
    void onInit() {
      super.onInit();

      fetchItems();
      tabController = TabController(length: 3, vsync: this);
      tabController.addListener(() {
        currentTabIndex.value = tabController.index;
        if(selectedIndex.value==0){
          fetchItems();
        }
      });
      focus = FocusNode();
      _inputTextController = StreamController<String>.broadcast();
      input.addListener(() {
        _inputTextController.add(input.text); // Emit the input text to the stream
      });

      _audioPlayer.onPlayerComplete.listen((_) {
        _currentlyPlayingIndex.value = null;
      });

      getItemFromMarks();
    }

    @override
    void onClose() {
      _audioPlayer.dispose();
      super.onClose();
    }

    void toggleExpansion(ItemModel model) {
      model.isExpand.toggle();
    }

    fetchItems() async {
      fireStoreResponse(ApiResponse.loading());
      try {
        String key = '';
        if (currentTabIndex.value == 0) {
          key = 'Kuy_Main';
        } else if (currentTabIndex.value == 1) {
          key = 'english';
        } else {
          key = 'khmer';
        }
        final querySnapshot = await item.orderBy(key, descending: false).get();
        List<ItemModel> items = querySnapshot.docs.map((doc) {
          return ItemModel.fromJson(doc.data());
        }).toList();
        fireStoreResponse(ApiResponse.allWord(items));
        itemWordList = items;
      } catch (e) {
        fireStoreResponse(ApiResponse.error(e.toString()));
      }
    }

    Future<void> searchItems(String searchTerm) async {
      List<ItemModel> searchList =
      selectedIndex.value == 0 ? itemWordList : markList;
      filteredList = searchList.where((item) {
        return item.khmer?.toLowerCase().contains(searchTerm.toLowerCase()) ==
            true ||
            item.english
                ?.toLowerCase()
                .contains(searchTerm.toLowerCase()) ==
                true ||
            item.Kuy_Main?.toLowerCase().contains(searchTerm.toLowerCase()) ==
                true ||
            item.kui_kantuer?.toLowerCase().contains(searchTerm.toLowerCase()) ==
                true ||
            item.kui_kantuery?.toLowerCase().contains(searchTerm.toLowerCase()) ==
                true;
      }).toList();
      if (filteredList.isNotEmpty) {
        fireStoreResponse(ApiResponse.search(filteredList));
      } else {
        fireStoreResponse(ApiResponse.error("ស្វែងរកមិនឃើញ"));
      }
    }

    void stopSearch() {
      focus.unfocus();
      filteredList.clear();
      fireStoreResponse(ApiResponse.loading());
      if (selectedIndex.value == 0) {
        getAllList();
      } else {
        getItemFromMark();
      }
      controller = ItemScrollController();
    }

    void getAllList() {
      fireStoreResponse(ApiResponse.allWord(itemWordList));
    }

    Future<void> saveItemToMark(ItemModel item) async {
      try {
        item.mark = true; // Mark the item
        markList.add(item); // Add the marked item to the markList

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('mark', json.encode(markList.map((item) => item.toJson()).toList()));

        if (selectedIndex == 0) {
          getAllList();
        }
        if (selectedIndex == 1) {
          fireStoreResponse(ApiResponse.mark(markList));
        }
      } catch (e) {
        fireStoreResponse(ApiResponse.error(e.toString()));
      }
    }

    Future<void> deleteItemFromMark(ItemModel item) async {
      fireStoreResponse(ApiResponse.loading());
      try {
        item.mark = false; // Mark item as not marked

        // Remove item from markList based on condition
        markList.removeWhere((markedItem) =>
        markedItem.khmer == item.khmer &&
            markedItem.Kuy_Main == item.Kuy_Main &&
            markedItem.english == item.english &&
            markedItem.detailKh == item.detailKh &&
            markedItem.detailEn == item.detailEn);

        // Update SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString(
            'mark', json.encode(markList.map((item) => item.toJson()).toList()));

        // Conditional data refreshing
        if (selectedIndex == 0) {
          getAllList();
        } else if (selectedIndex == 1) {
          fireStoreResponse(ApiResponse.mark(markList));
        }
      } catch (e) {
        fireStoreResponse(ApiResponse.error(e.toString()));
      }
    }

    Future<void> getItemFromMark() async {
      fireStoreResponse(ApiResponse.loading());

      try {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? jsonString = prefs.getString('mark');

        if (jsonString == null || jsonString.isEmpty) {
          fireStoreResponse(ApiResponse.error("Mark is empty"));
          return;
        }

        List<dynamic> jsonData = json.decode(jsonString);
        markList = jsonData
            .map((itemJson) =>
            ItemModel.fromJson(itemJson as Map<String, dynamic>))
            .toList();

        for (var item in itemWordList) {
          int index = markList.indexWhere((markedItem) =>
          markedItem.khmer == item.khmer &&
              // Adjust the property names to match the corrected ItemModel properties
              markedItem.Kuy_Main ==
                  item.Kuy_Main && // Assuming corrected property name
              markedItem.english == item.english &&
              markedItem.detailKh == item.detailKh &&
              markedItem.detailEn == item.detailEn);

          item.mark = index != -1; // Mark the item if found in markList.
        }

        fireStoreResponse(markList.isNotEmpty ? ApiResponse.mark(markList) : ApiResponse.error("Mark is empty"));

      } catch (e) {
        fireStoreResponse(
            ApiResponse.error("Error accessing SharedPreferences: $e"));
      }
    }
    Future<void> getItemFromMarks() async {

      try {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? jsonString = prefs.getString('mark');

        if (jsonString == null || jsonString.isEmpty) {
          return;
        }

        List<dynamic> jsonData = json.decode(jsonString);
        markList = jsonData
            .map((itemJson) =>
            ItemModel.fromJson(itemJson as Map<String, dynamic>))
            .toList();

        for (var item in itemWordList) {
          int index = markList.indexWhere((markedItem) =>
          markedItem.khmer == item.khmer &&
              // Adjust the property names to match the corrected ItemModel properties
              markedItem.Kuy_Main ==
                  item.Kuy_Main && // Assuming corrected property name
              markedItem.english == item.english &&
              markedItem.detailKh == item.detailKh &&
              markedItem.detailEn == item.detailEn);

          item.mark = index != -1; // Mark the item if found in markList.
        }



      } catch (e) {
        print(e);
      }
    }

    void checkMark() {
      Set<String?> markedTitles = markList.map((item) => item.khmer).toSet();
      for (var item in itemWordList) {
        item.mark = markedTitles.contains(item.khmer);
      }
    }

    Future<void> saveRecentSearch(RecentModel item) async {
      try {
        // Check if the item already exists in the recentList
        if (!recentList.any((element) => element.recent == item.recent)) {
          recentList.add(
              item); // Add the item to the recentList only if it doesn't already exist
        }

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('recent',
            json.encode(recentList.map((item) => item.toJson()).toList()));


      } catch (e) {
        fireStoreResponse(ApiResponse.error(e.toString()));
      }
    }

    Future<void> deleteRecentSearch(RecentModel item) async {
      fireStoreResponse(ApiResponse.loading());
      try {
        recentList.removeWhere((markedItem) => markedItem.recent == item.recent);

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString('recent',
            json.encode(recentList.map((item) => item.toJson()).toList()));

        if (recentList.isNotEmpty) {
          fireStoreResponse(ApiResponse.recent(recentList));
        } else {
          fireStoreResponse(ApiResponse.error("No recent searches"));
        }
      } catch (e) {
        fireStoreResponse(ApiResponse.error(e.toString()));
      }
    }

    Future<void> clearRecentItems() async {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('recent'); // Remove the stored "recent" key
        recentList.clear(); // Clear the list in your ViewModel
        fireStoreResponse(ApiResponse.recent(
            recentList)); // Update your response state as needed
      } catch (e) {
        fireStoreResponse(ApiResponse.error("Error clearing recent items: $e"));
      }
    }

    Future<void> getItemRecent() async {
      fireStoreResponse(ApiResponse.loading());
      recentList.clear();

      SharedPreferences.getInstance().then((prefs) {
        String? jsonString = prefs.getString('recent');

        if (jsonString == null || jsonString.isEmpty) {
          fireStoreResponse(ApiResponse.error("No recent searches"));
        } else {
          try {
            List<dynamic> jsonData = json.decode(jsonString);
            recentList = jsonData
                .map((itemJson) =>
                RecentModel.fromJson(itemJson as Map<String, dynamic>))
                .toList();

            for (var item in recentList) {
              recentList
                  .indexWhere((markedItem) => markedItem.recent == item.recent);
            }

            if (recentList.isNotEmpty) {
              fireStoreResponse(ApiResponse.recent(recentList));
            } else {
              fireStoreResponse(ApiResponse.error("No recent searches"));
            }
          } catch (e) {
            fireStoreResponse(ApiResponse.error("Error $e"));
          }
        }
      }).catchError((error) {
        fireStoreResponse(
            ApiResponse.error("Error accessing SharedPreferences."));
      });
    }

    Future<void> playAudio(String url, int index) async {
      // Before playing a new audio, stop any currently playing audio
      await _audioPlayer.stop();
      // Check if the requested audio URL is already marked as playing
      if (_currentlyPlayingIndex.value == index) {
        _currentlyPlayingIndex.value = null;
      } else {
        _currentlyPlayingIndex.value = index;
        // Determine the local file path
        String fileName = url.split('/').last;
        Directory appDocDir = await getApplicationDocumentsDirectory();
        String filePath = '${appDocDir.path}/$fileName';
        File audioFile = File(filePath);

        // Check if the audio file exists locally
        if (await audioFile.exists()) {
          // Play the audio file from local storage
          print("Playing from cache");
          await _audioPlayer.play(DeviceFileSource(filePath));
        } else {
          // If the audio file doesn't exist locally, download it then play
          print("Downloading and playing");
          HttpClient httpClient = HttpClient();
          try {
            var request = await httpClient.getUrl(Uri.parse(url));
            var response = await request.close();
            await response.pipe(audioFile.openWrite());
            await _audioPlayer.play(DeviceFileSource(filePath));
          } finally {
            httpClient.close();
          }
        }
      }

      // Listen for when the audio completes to clear the currently playing state
      _audioPlayer.onPlayerComplete.listen((event) {
        _currentlyPlayingIndex.value = null;
      });
    }

    ItemModel? getRandom() {
      if (itemWordList.isNotEmpty) {
        var now = DateTime.now();
        var formatter = DateFormat('yyyyMMdd'); // Format date as YYYYMMDD
        var formattedDate = formatter.format(now);
        int seed = int.parse(formattedDate);
        var random = Random(seed);
        int index = random.nextInt(itemWordList.length);
        return itemWordList[index];
      }
      return null;
    }

    void scrollToIndex(String tag, List<ItemModel> list) {
      int targetIndex = -1; // Default to an invalid index

      print(tag);
      switch (currentTabIndex.value) {
        case 0:
          targetIndex = list.indexWhere((item) => item.Kuy_Main?.startsWith(tag) ?? false);
          break;
        case 1:
          targetIndex = list.indexWhere((item) => item.english?.startsWith(tag)?? false);
          break;
        default:
          targetIndex = list.indexWhere((item) => item.khmer?.startsWith(tag) ?? false);
          break;
      }

      print(list.length);

      if (targetIndex >= 0 && targetIndex < list.length && list.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          controller.jumpTo(index: targetIndex);
        });
      }
    }

    List<String> getIndexBarData(List<ItemModel> list) {
      if (currentTabIndex.value == 0) {
        final Set<String> uniqueFirstLetters = list.map((item) => item.Kuy_Main?.isNotEmpty == true ? item.Kuy_Main![0] : null) // Extract first character
            .whereType<String>() // Remove null values
            .toSet(); // Keep unique first characters
        return uniqueFirstLetters.toList()
          ..sort(); // Convert set to list and sort it
      } else if (currentTabIndex.value == 1) {
        final Set<String> uniqueFirstLetters = list
            .map((item) => item.english?.isNotEmpty == true
            ? item.english![0]
            : null) // Extract first character
            .whereType<String>() // Remove null values
            .toSet(); // Keep unique first characters
        return uniqueFirstLetters.toList()
          ..sort(); // Convert set to list and sort it
      } else {
        final Set<String> uniqueFirstLetters = list
            .map((item) => item.khmer?.isNotEmpty == true
            ? item.khmer![0]
            : null) // Extract first character
            .whereType<String>() // Remove null values
            .toSet(); // Keep unique first characters
        return uniqueFirstLetters.toList()
          ..sort(); // Convert set to list and sort it
      }
    }
  }