import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/model/video_base_model.dart';

import '../adult/adult_game_list_item_model.dart';
import '../comics/comics_book.dart';
import '../community/community_model.dart';
import '../meet/meet_user_list_model.dart';
import '../novel/novel_model.dart';
import '../search/same_city_model.dart';

class WatchHistoryModel {
  List<VideoBaseModel>? videoList;
  List<CommunityModel>? dynamicList;
  List<ComicsBookModel>? comicsList;
  List<MeetUserListModel>? meetUserList;
  List<NovelModel>? fictionBrowseHistories;
  List<AdultGameListItemModel>? adultGameHistories;
  String? domain;

  WatchHistoryModel({
    this.videoList,
    this.dynamicList,
    this.comicsList,
    this.meetUserList,
    this.domain,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('videoList', this.videoList?.map((v) => v.toJson()).toList())
      ..put('dynamicList', this.dynamicList?.map((v) => v.toJson()).toList())
      ..put('comicsList', this.comicsList?.map((v) => v.toJson()).toList())
      ..put('meetUserList', this.meetUserList?.map((v) => v.toJson()).toList())
      ..put('meetUserList', this.meetUserList?.map((v) => v.toJson()).toList())
      ..put('fictionBrowseHistories',
          this.fictionBrowseHistories?.map((v) => v.toJson()).toList())
      ..put('adultGameHistories',
          this.adultGameHistories?.map((v) => v.toJson()).toList())
      ..put('domain', this.domain);
  }

  WatchHistoryModel.fromJson(Map<String, dynamic> json) {
    this.videoList = json.asList<VideoBaseModel>('videoList',
        (v) => VideoBaseModel.fromJson(Map<String, dynamic>.from(v)));
    this.dynamicList = json.asList<CommunityModel>('dynamicList',
        (v) => CommunityModel.fromJson(Map<String, dynamic>.from(v)));
    this.comicsList = json.asList<ComicsBookModel>('comicsList',
        (v) => ComicsBookModel.fromJson(Map<String, dynamic>.from(v)));
    this.meetUserList = json.asList<MeetUserListModel>('meetUserList',
        (v) => MeetUserListModel.fromMap(Map<String, dynamic>.from(v)));
    this.fictionBrowseHistories = json.asList<NovelModel>(
        'fictionBrowseHistories',
        (v) => NovelModel.fromJson(Map<String, dynamic>.from(v)));
    this.adultGameHistories = json.asList<AdultGameListItemModel>('adultGameHistories',
        (v) => AdultGameListItemModel.fromJson(Map<String, dynamic>.from(v)));
    this.domain = json.asString('domain');
  }

  static WatchHistoryModel toBean(Map<String, dynamic> json) =>
      WatchHistoryModel.fromJson(json);
}
