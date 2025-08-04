import 'package:json2dart_safe/json2dart.dart';

import '../common_tag_model.dart';

class NovelDetailsModel {
  Anchor? anchor;
  String? authorName;
  String? backImg;
  double? buyScore;
  List<Chapters>? chapters;
  List<ClassList>? classList;
  int? commentNum;
  int? chapterNewNum;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionId;
  int? fictionSpace;
  String? fictionTitle;
  int? fictionType;
  int? income;
  String? info;
  bool? isLike;
  bool? isBookshelf;
  bool? end;
  String? logo;
  String? nickName;
  int? price;
  List<CommonTagModel>? tagList;
  String? updatedAt;
  int? userId;

  NovelDetailsModel({
    this.anchor,
    this.authorName,
    this.backImg,
    this.buyScore,
    this.chapters,
    this.classList,
    this.commentNum,
    this.chapterNewNum,
    this.coverImg,
    this.createdAt,
    this.domain,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionId,
    this.fictionSpace,
    this.fictionTitle,
    this.fictionType,
    this.income,
    this.info,
    this.isLike,
    this.isBookshelf,
    this.end,
    this.logo,
    this.nickName,
    this.price,
    this.tagList,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('anchor', this.anchor?.toJson())
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('buyScore', this.buyScore)
      ..put('chapters', this.chapters?.map((v) => v.toJson()).toList())
      ..put('classList', this.classList?.map((v) => v.toJson()).toList())
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('createdAt', this.createdAt)
      ..put('domain', this.domain)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('fictionId', this.fictionId)
      ..put('fictionSpace', this.fictionSpace)
      ..put('fictionTitle', this.fictionTitle)
      ..put('fictionType', this.fictionType)
      ..put('income', this.income)
      ..put('info', this.info)
      ..put('isLike', this.isLike)
      ..put('isBookshelf', this.isBookshelf)
      ..put('end', this.end)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('price', this.price)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  NovelDetailsModel.fromJson(Map<String, dynamic> json) {
    this.anchor = json.asBean(
        'anchor', (v) => Anchor.fromJson(Map<String, dynamic>.from(v)));
    this.authorName = json['authorName'];
    this.backImg = json['backImg'];
    this.chapters = json['chapters'] != null
        ? List<Chapters>.from(json['chapters'].map((x) => Chapters.fromJson(x)))
        : null;
    this.classList = (json['classList'] as List<dynamic>?)?.map((item) {
      return ClassList.fromJson(item);
    }).toList();

    this.commentNum = json['commentNum'];
    this.coverImg = json['coverImg'];
    this.createdAt = json['createdAt'];
    this.domain = json['domain'];
    this.fakeLikes = json['fakeLikes'];
    this.chapterNewNum = json['chapterNewNum'];
    this.fakeWatchTimes = json['fakeWatchTimes'];
    this.fictionId = json['fictionId'];
    this.fictionSpace = json['fictionSpace'];
    this.fictionTitle = json['fictionTitle'];
    this.fictionType = json['fictionType'];
    this.income = json['income'];
    this.info = json['info'];
    this.isLike = json['isLike'];
    this.isBookshelf = json['isBookshelf'];
    this.logo = json['logo'];
    this.nickName = json['nickName'];
    this.buyScore = json['buyScore'];
    this.end = json['end'];
    this.price = json['price'];
    this.tagList = (json['tagList'] as List<dynamic>?)?.map((item) {
      return CommonTagModel.fromJson(item);
    }).toList();
    this.updatedAt = json['updatedAt'];
    this.userId = json['userId'];
  }

  static NovelDetailsModel toBean(Map<String, dynamic> json) =>
      NovelDetailsModel.fromJson(json);
}

class Anchor {
  int? anchorId;
  String? anchorLogo;
  String? anchorName;

  Anchor({
    this.anchorId,
    this.anchorLogo,
    this.anchorName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('anchorId', this.anchorId)
      ..put('anchorLogo', this.anchorLogo)
      ..put('anchorName', this.anchorName);
  }

  Anchor.fromJson(Map<String, dynamic> json) {
    this.anchorId = json.asInt('anchorId');
    this.anchorLogo = json.asString('anchorLogo');
    this.anchorName = json.asString('anchorName');
  }
}

class Chapters {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? feeType;
  int? price;

  Chapters({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.feeType,
    this.price,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('feeType', this.feeType)
      ..put('price', this.price)
      ..put('chapterTitle', this.chapterTitle);
  }

  Chapters.fromJson(Map<String, dynamic> json) {
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.feeType = json.asInt('feeType');
    this.price = json.asInt('price');
  }
}

class ClassList {
  int? classId;
  String? title;

  ClassList({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('title', this.title);
  }

  ClassList.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.title = json.asString('title');
  }
}
