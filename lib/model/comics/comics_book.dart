import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';

import 'comics_base.dart';

class ComicsBookModel {
  String? id;
  String? authorName;
  String? backImg;
  List<ChapterList>? chapterList;
  int? chapterNewNum;
  int? hisChapterNum;
  List<ClassList>? classList;
  int? comicsId;
  String? comicsTitle;
  String? coverImg;
  String? createdAt;
  String? domain;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? payType;
  double? price;
  String? info;
  bool? isBooking;
  bool? isEnd;
  bool? isLike;
  bool? isShelf;
  bool? canWatch;
  int? lastReadChapterId;
  String? logo;
  String? nickName;
  int? hotRankNum;
  int? newRankNum;
  int? endRankNum;
  int? likeRankNum;
  int? commentNum;
  int? watchCondition;
  List<StationList>? stationList;
  List<TagList>? tagList;
  String? updatedAt;
  int? userId;
  int? firstChapterId;
  RxBool isSelected = false.obs;

  ComicsBookModel(
      {this.authorName,
      this.id,
      this.backImg,
      this.chapterList,
      this.chapterNewNum,
      this.hisChapterNum,
      this.classList,
      this.comicsId,
      this.payType,
      this.isShelf,
      this.price,
      this.canWatch,
      this.comicsTitle,
      this.coverImg,
      this.commentNum,
      this.createdAt,
      this.domain,
      this.watchCondition,
      this.fakeLikes,
      this.fakeWatchTimes,
      this.info,
      this.isBooking,
      this.isEnd,
      this.isLike,
      this.hotRankNum,
      this.newRankNum,
      this.endRankNum,
      this.likeRankNum,
      this.lastReadChapterId,
      this.logo,
      this.nickName,
      this.stationList,
      this.tagList,
      this.updatedAt,
      this.userId,
      this.firstChapterId});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('authorName', this.authorName)
      ..put('backImg', this.backImg)
      ..put('chapterList', this.chapterList?.map((v) => v.toJson()).toList())
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('hisChapterNum', this.hisChapterNum)
      ..put('classList', this.classList?.map((v) => v.toJson()).toList())
      ..put('comicsId', this.comicsId)
      ..put('comicsTitle', this.comicsTitle)
      ..put('payType', this.payType)
      ..put('coverImg', this.coverImg)
      ..put('watchCondition', this.watchCondition)
      ..put('createdAt', this.createdAt)
      ..put('price', this.price)
      ..put('isShelf', this.isShelf)
      ..put('commentNum', this.commentNum)
      ..put('canWatch', this.canWatch)
      ..put('domain', this.domain)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('info', this.info)
      ..put('isBooking', this.isBooking)
      ..put('isEnd', this.isEnd)
      ..put('isLike', this.isLike)
      ..put('lastReadChapterId', this.lastReadChapterId)
      ..put('logo', this.logo)
          .put('hotRankNum', this.hotRankNum)
      ..put('newRankNum', this.newRankNum)
      ..put('endRankNum', this.endRankNum)
      ..put('likeRankNum', this.likeRankNum)
      ..put('nickName', this.nickName)
      ..put('stationList', this.stationList?.map((v) => v.toJson()).toList())
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('firstChapterId', this.firstChapterId);
  }

  ComicsBookModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.authorName = json.asString('authorName');
    this.backImg = json.asString('backImg');
    this.chapterList = json.asList<ChapterList>('chapterList',
        (v) => ChapterList.fromJson(Map<String, dynamic>.from(v)));
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.hisChapterNum = json.asInt('hisChapterNum');
    this.classList = json.asList<ClassList>(
        'classList', (v) => ClassList.fromJson(Map<String, dynamic>.from(v)));
    this.comicsId = json.asInt('comicsId');
    this.comicsTitle = json.asString('comicsTitle');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.domain = json.asString('domain');
    this.fakeLikes = json.asInt('fakeLikes');
    this.payType = json.asInt('payType');
    this.commentNum = json.asInt('commentNum');
    this.price = json.asDouble('price');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.info = json.asString('info');
    this.isBooking = json.asBool('isBooking');
    this.isEnd = json.asBool('isEnd');
    this.isShelf = json.asBool('isShelf');
    this.isLike = json.asBool('isLike');
    this.watchCondition = json.asInt('watchCondition');
    this.lastReadChapterId = json.asInt('lastReadChapterId');
    this.hotRankNum = json.asInt('hotRankNum');
    this.newRankNum = json.asInt('newRankNum');
    this.endRankNum = json.asInt('endRankNum');
    this.likeRankNum = json.asInt('likeRankNum');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.stationList = json.asList<StationList>('stationList',
        (v) => StationList.fromJson(Map<String, dynamic>.from(v)));
    this.tagList = json.asList<TagList>(
        'tagList', (v) => TagList.fromJson(Map<String, dynamic>.from(v)));
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.firstChapterId = json.asInt('firstChapterId');
  }

  bool isCanWatch() {
    return canWatch == true;
  }

  static ComicsBookModel toBean(Map<String, dynamic> json) =>
      ComicsBookModel.fromJson(json);
}

class ChapterList {
  int? chapterId;
  int? chapterNum;
  String? chapterTitle;
  int? comicsId;
  String? coverImg;
  String? createdAt;
  int? fakeWatchTimes;
  int? payType;
  double? price;
  bool? canWatch;

  ChapterList({
    this.chapterId,
    this.chapterNum,
    this.chapterTitle,
    this.comicsId,
    this.coverImg,
    this.payType,
    this.price,
    this.canWatch,
    this.createdAt,
    this.fakeWatchTimes,
  });

  bool isCanWatch() {
    return canWatch == true;
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterId', this.chapterId)
      ..put('chapterNum', this.chapterNum)
      ..put('chapterTitle', this.chapterTitle)
      ..put('comicsId', this.comicsId)
      ..put('payType', this.payType)
      ..put('canWatch', this.canWatch)
      ..put('price', this.price)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fakeWatchTimes', this.fakeWatchTimes);
  }

  ChapterList.fromJson(Map<String, dynamic> json) {
    this.chapterId = json.asInt('chapterId');
    this.chapterNum = json.asInt('chapterNum');
    this.chapterTitle = json.asString('chapterTitle');
    this.comicsId = json.asInt('comicsId');
    this.price = json.asDouble('price');
    this.payType = json.asInt('payType');
    this.canWatch = json.asBool('canWatch');
    this.coverImg = json.asString('coverImg');
    this.createdAt = json.asString('createdAt');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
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

class StationList {
  int? stationId;
  String? stationName;

  StationList({
    this.stationId,
    this.stationName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('stationId', this.stationId)
      ..put('stationName', this.stationName);
  }

  StationList.fromJson(Map<String, dynamic> json) {
    this.stationId = json.asInt('stationId');
    this.stationName = json.asString('stationName');
  }
}
