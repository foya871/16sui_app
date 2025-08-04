/// data : [{"videoId":6872,"title":"为了女儿单身11年岳母和女婿婚房乱伦，真实山东畜生女婿老婆怀孕期间和岳母乱伦","coverImg":"image/es/sh/o4/xm/88a1fb9bc5fe494392cd309de3c37fee.jpg","verticalImg":"","playTime":1734,"size":234988563,"height":720,"width":1280,"tags":["岳母"],"likes":6791,"favorites":6040,"watchNum":55832,"realShareNum":0,"commentNum":15,"price":0,"videoType":1,"reviewDate":"2024-12-26T05:11:09.391+00:00","clickNum":55832,"createdAt":"2024-12-26T05:11:09.391+00:00"},{"videoId":1059,"title":"【中文字幕】11妈妈的巨乳朋友，超丰满人妻勾引我中出内射，熟女阿姨调教小学生","coverImg":"image/fa/wz/3j/be/09b5c167f1c24beb9728a9ec4ae7be1c.jpg","verticalImg":"","playTime":1569,"size":516377327,"height":720,"width":1280,"tags":["小学生"],"likes":4110,"favorites":3236,"watchNum":51727,"realShareNum":0,"commentNum":14,"price":0,"videoType":1,"reviewDate":"2024-12-26T05:34:08.845+00:00","clickNum":51727,"createdAt":"2024-12-26T05:34:08.845+00:00"},{"videoId":5232,"title":"17岁女孩与父亲4个月内发生11次关系，借送大学连续内射两次！！","coverImg":"jpb/20231230/vl/sh/bp/bs/f49f6bc859234228b450e44ee833d6a0-1.jpg","verticalImg":"","playTime":1559,"size":422803348,"height":720,"width":1280,"tags":["父女"],"likes":968,"favorites":1546,"watchNum":12120,"realShareNum":0,"commentNum":0,"price":0,"videoType":1,"reviewDate":"2024-12-26T04:24:09.591+00:00","clickNum":12120,"createdAt":"2024-12-26T04:24:09.591+00:00"},{"videoId":760,"title":"初中生小表妹被哥哥调教吃鸡无情爆插。第11期","coverImg":"imagebj/zu/mn/c5/73/b5937f152f8d4d3babe0edad7720ffc7.jpg","verticalImg":null,"playTime":412,"size":120356839,"height":1440,"width":720,"tags":["初中生"],"likes":1900,"favorites":1868,"watchNum":9316,"realShareNum":0,"commentNum":0,"price":2,"videoType":2,"reviewDate":"2024-12-25T21:16:24.945+00:00","clickNum":9316,"createdAt":"2024-12-25T21:16:24.945+00:00"},{"videoId":6832,"title":"为了女儿单身11年岳母和女婿婚房乱伦真实山东畜生女婿老婆怀孕期间和岳母乱伦","coverImg":"image/7i/b9/0c/pf/010567fbb7814410b8aa3b17c6618de0.jpg","verticalImg":"","playTime":1794,"size":372148934,"height":720,"width":1280,"tags":["岳母"],"likes":850,"favorites":849,"watchNum":8019,"realShareNum":0,"commentNum":0,"price":0,"videoType":1,"reviewDate":"2024-12-26T02:20:03.257+00:00","clickNum":8019,"createdAt":"2024-12-26T02:20:03.257+00:00"},{"videoId":7135,"title":"单身11年岳母和女婿婚房乱伦真实女婿老婆怀孕期间和岳母乱伦","coverImg":"imagebj/s4/t8/8x/ey/c8a9bf0aac8341a588222395e03475a2.jpg","verticalImg":null,"playTime":1794,"size":372148935,"height":720,"width":1280,"tags":["岳母"],"likes":1924,"favorites":927,"watchNum":7800,"realShareNum":0,"commentNum":0,"price":0,"videoType":1,"reviewDate":"2024-12-25T17:38:52.726+00:00","clickNum":7800,"createdAt":"2024-12-25T17:38:52.726+00:00"},{"videoId":1213,"title":"11【小学生偷拍】私人收藏 冒死偷拍老师校长内裤","coverImg":"image/vl/lw/sa/zl/d82d56e7f2594efaab6f93e132c11f5d.jpg","verticalImg":null,"playTime":785,"size":76261022,"height":480,"width":848,"tags":["小学生"],"likes":519,"favorites":975,"watchNum":6586,"realShareNum":0,"commentNum":0,"price":4,"videoType":2,"reviewDate":"2024-12-26T01:01:32.127+00:00","clickNum":6586,"createdAt":"2024-12-26T01:01:32.127+00:00"},{"videoId":6743,"title":"【乱伦丈母娘】为了女儿单身11年岳母和女婿婚房乱伦，真实山东畜生女婿老婆怀孕期间和岳母乱伦","coverImg":"image/ci/o2/4d/rp/6da24663f91b4d389ad8aeb820bb26a1.jpg","verticalImg":"","playTime":1795,"size":281576837,"height":540,"width":960,"tags":["岳母"],"likes":805,"favorites":1026,"watchNum":6161,"realShareNum":0,"commentNum":0,"price":5,"videoType":2,"reviewDate":"2024-12-25T19:22:49.572+00:00","clickNum":6161,"createdAt":"2024-12-25T19:22:49.572+00:00"},{"videoId":4559,"title":"11.7新/把制服女孩下药迷奸内射","coverImg":"image/18/yk/oi/hx/65e711db8fcb4752a32e2c2006c2a222.jpg","verticalImg":null,"playTime":9128,"size":1999829132,"height":720,"width":1280,"tags":["真实迷奸"],"likes":380,"favorites":42,"watchNum":4795,"realShareNum":0,"commentNum":0,"price":0,"videoType":1,"reviewDate":"2024-12-26T01:47:30.048+00:00","clickNum":4795,"createdAt":"2024-12-26T01:47:30.048+00:00"}]

class VideoSearhHotModel {
  VideoSearhHotModel({
    List<VideoSearhHotItemModel>? data,
  }) {
    _data = data;
  }

  VideoSearhHotModel.fromJson(dynamic json) {
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(VideoSearhHotItemModel.fromJson(v));
      });
    }
  }

  List<VideoSearhHotItemModel>? _data;

  VideoSearhHotModel copyWith({
    List<VideoSearhHotItemModel>? data,
  }) =>
      VideoSearhHotModel(
        data: data ?? _data,
      );

  List<VideoSearhHotItemModel>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// videoId : 6872
/// title : "为了女儿单身11年岳母和女婿婚房乱伦，真实山东畜生女婿老婆怀孕期间和岳母乱伦"
/// coverImg : "image/es/sh/o4/xm/88a1fb9bc5fe494392cd309de3c37fee.jpg"
/// verticalImg : ""
/// playTime : 1734
/// size : 234988563
/// height : 720
/// width : 1280
/// tags : ["岳母"]
/// likes : 6791
/// favorites : 6040
/// watchNum : 55832
/// realShareNum : 0
/// commentNum : 15
/// price : 0
/// videoType : 1
/// reviewDate : "2024-12-26T05:11:09.391+00:00"
/// clickNum : 55832
/// createdAt : "2024-12-26T05:11:09.391+00:00"

class VideoSearhHotItemModel {
  VideoSearhHotItemModel({
    dynamic? videoId,
    String? title,
    String? coverImg,
    String? verticalImg,
    dynamic? playTime,
    dynamic? size,
    dynamic? height,
    dynamic? width,
    List<String>? tags,
    dynamic? likes,
    dynamic? favorites,
    dynamic? watchNum,
    dynamic? realShareNum,
    dynamic? commentNum,
    dynamic? price,
    dynamic? videoType,
    String? reviewDate,
    dynamic? clickNum,
    String? createdAt,
  }) {
    _videoId = videoId;
    _title = title;
    _coverImg = coverImg;
    _verticalImg = verticalImg;
    _playTime = playTime;
    _size = size;
    _height = height;
    _width = width;
    _tags = tags;
    _likes = likes;
    _favorites = favorites;
    _watchNum = watchNum;
    _realShareNum = realShareNum;
    _commentNum = commentNum;
    _price = price;
    _videoType = videoType;
    _reviewDate = reviewDate;
    _clickNum = clickNum;
    _createdAt = createdAt;
  }

  VideoSearhHotItemModel.fromJson(dynamic json) {
    _videoId = json['videoId'];
    _title = json['title'];
    _coverImg = json['coverImg'];
    _verticalImg = json['verticalImg'];
    _playTime = json['playTime'];
    _size = json['size'];
    _height = json['height'];
    _width = json['width'];
    _tags = json['tags'] != null ? json['tags'].cast<String>() : [];
    _likes = json['likes'];
    _favorites = json['favorites'];
    _watchNum = json['watchNum'];
    _realShareNum = json['realShareNum'];
    _commentNum = json['commentNum'];
    _price = json['price'];
    _videoType = json['videoType'];
    _reviewDate = json['reviewDate'];
    _clickNum = json['clickNum'];
    _createdAt = json['createdAt'];
  }

  dynamic? _videoId;
  String? _title;
  String? _coverImg;
  String? _verticalImg;
  dynamic? _playTime;
  dynamic? _size;
  dynamic? _height;
  dynamic? _width;
  List<String>? _tags;
  dynamic? _likes;
  dynamic? _favorites;
  dynamic? _watchNum;
  dynamic? _realShareNum;
  dynamic? _commentNum;
  dynamic? _price;
  dynamic? _videoType;
  String? _reviewDate;
  dynamic? _clickNum;
  String? _createdAt;

  VideoSearhHotItemModel copyWith({
    dynamic? videoId,
    String? title,
    String? coverImg,
    String? verticalImg,
    dynamic? playTime,
    dynamic? size,
    dynamic? height,
    dynamic? width,
    List<String>? tags,
    dynamic? likes,
    dynamic? favorites,
    dynamic? watchNum,
    dynamic? realShareNum,
    dynamic? commentNum,
    dynamic? price,
    dynamic? videoType,
    String? reviewDate,
    dynamic? clickNum,
    String? createdAt,
  }) =>
      VideoSearhHotItemModel(
        videoId: videoId ?? _videoId,
        title: title ?? _title,
        coverImg: coverImg ?? _coverImg,
        verticalImg: verticalImg ?? _verticalImg,
        playTime: playTime ?? _playTime,
        size: size ?? _size,
        height: height ?? _height,
        width: width ?? _width,
        tags: tags ?? _tags,
        likes: likes ?? _likes,
        favorites: favorites ?? _favorites,
        watchNum: watchNum ?? _watchNum,
        realShareNum: realShareNum ?? _realShareNum,
        commentNum: commentNum ?? _commentNum,
        price: price ?? _price,
        videoType: videoType ?? _videoType,
        reviewDate: reviewDate ?? _reviewDate,
        clickNum: clickNum ?? _clickNum,
        createdAt: createdAt ?? _createdAt,
      );

  dynamic? get videoId => _videoId;

  String? get title => _title;

  String? get coverImg => _coverImg;

  String? get verticalImg => _verticalImg;

  dynamic? get playTime => _playTime;

  dynamic? get size => _size;

  dynamic? get height => _height;

  dynamic? get width => _width;

  List<String>? get tags => _tags;

  dynamic? get likes => _likes;

  dynamic? get favorites => _favorites;

  dynamic? get watchNum => _watchNum;

  dynamic? get realShareNum => _realShareNum;

  dynamic? get commentNum => _commentNum;

  dynamic? get price => _price;

  dynamic? get videoType => _videoType;

  String? get reviewDate => _reviewDate;

  dynamic? get clickNum => _clickNum;

  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['videoId'] = _videoId;
    map['title'] = _title;
    map['coverImg'] = _coverImg;
    map['verticalImg'] = _verticalImg;
    map['playTime'] = _playTime;
    map['size'] = _size;
    map['height'] = _height;
    map['width'] = _width;
    map['tags'] = _tags;
    map['likes'] = _likes;
    map['favorites'] = _favorites;
    map['watchNum'] = _watchNum;
    map['realShareNum'] = _realShareNum;
    map['commentNum'] = _commentNum;
    map['price'] = _price;
    map['videoType'] = _videoType;
    map['reviewDate'] = _reviewDate;
    map['clickNum'] = _clickNum;
    map['createdAt'] = _createdAt;
    return map;
  }
}
