import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:azlistview/azlistview.dart';


class ItemModel implements ISuspensionBean {
  final String id;
  final String? khmer;
  final String? Kuy_Main; // Ensure this name matches in JSON.
  final String? kui_kantuer;
  final String? kui_kantuery;
  final String? english;
  final String? detailKh;
  final String? detailEn;
  final String? url;
  final List<Wave> wave;
  final List<Pronoun> pronoun;
  final List<PronounEng> pronounEng;

  RxBool isExpand;
  String? suspensionTag;
  bool mark;
  bool isShowSuspension;

  ItemModel({
    String? id,
    this.khmer,
    this.Kuy_Main,
    this.kui_kantuer,
    this.kui_kantuery,
    this.english,
    this.detailKh,
    this.detailEn,
    this.url,
    required this.pronoun,
    required this.pronounEng,
    required this.wave,
    bool isExpanded = false,
    this.mark = false,
    this.isShowSuspension = true,
    this.suspensionTag,
  })  : id = id ?? DateTime.now().toIso8601String(),
        isExpand = isExpanded.obs;

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    List<Wave> waveList = [];
    if (json['wave'] != null) {
      waveList = List<Wave>.from(json['wave'].map((item) => Wave.fromJson(item)));
    }
    List<Pronoun> pronoun = [];
    if (json['pronoun'] != null) {
      pronoun = List<Pronoun>.from(json['pronoun'].map((item) => Pronoun.fromJson(item)));
    }

    List<PronounEng> pronounEng = [];
    if (json['pronounEng'] != null) {
      pronounEng = List<PronounEng>.from(json['pronounEng'].map((item) => PronounEng.fromJson(item)));
    }

    return ItemModel(
      id: json["id"],
      khmer: json["khmer"],
      Kuy_Main: json["Kuy_Main"], // Ensure these match your JSON keys.
      kui_kantuer: json["kui_kantuer"],
      kui_kantuery: json["kui_kantuery"],
      english: json['english'],
      detailKh: json["detailKh"],
      detailEn: json["detailEn"],
      url: json['url'],
      wave: waveList,
      pronoun: pronoun,
      pronounEng: pronounEng,
      mark: json['mark'] ?? false,
      isExpanded: json['isExpand'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "khmer": khmer,
      "Kuy_Main": Kuy_Main, // Keep consistency in naming.
      "kui_kantuer": kui_kantuer,
      "kui_kantuery": kui_kantuery,
      "english": english,
      "detailKh": detailKh,
      "detailEn": detailEn,
      "url": url,
      'wave': wave.map((w) => w.toJson()).toList(),
      'pronoun':pronoun.map((w) => w.toJson()).toList(),
      'pronounEng':pronounEng.map((w) => w.toJson()).toList(),
      "mark": mark,
    };
  }
  Map<String, dynamic> toJsonUpdate() {
    return {
      "khmer": khmer,
      "Kuy_Main": Kuy_Main,
      "kui_kantuer": kui_kantuer,
      "kui_kantuery": kui_kantuery,
      "english": english,
      "detailKh": detailKh,
      "detailEn": detailEn,
      "url": url,
      'wave': wave.map((w) => w.toJson()).toList(),
      'pronoun':pronoun.map((w) => w.toJson()).toList(),
      'pronounEng':pronounEng.map((w) => w.toJson()).toList(),
      "mark": mark,
    };
  }

  @override
  String getSuspensionTag() => suspensionTag ?? '';

  @override
  String toString() => khmer ?? '';
}

class Wave {
  String url;

  Wave({required this.url});

  factory Wave.fromJson(Map<String, dynamic> json) {
    return Wave(url: json['url']);
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }
}

class Pronoun {
  String pronoun;

  Pronoun({required this.pronoun});

  factory Pronoun.fromJson(Map<String, dynamic> json) {
    return Pronoun(pronoun: json['pronoun']);
  }

  Map<String, dynamic> toJson() {
    return {
      'pronoun': pronoun,
    };
  }
}

class PronounEng {
  String pronounEng;

  PronounEng({required this.pronounEng});

  factory PronounEng.fromJson(Map<String, dynamic> json) {
    return PronounEng(pronounEng: json['pronounEng']);
  }

  Map<String, dynamic> toJson() {
    return {
      'pronounEng': pronounEng,
    };
  }
}




