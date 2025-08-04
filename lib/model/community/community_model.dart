import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/community_info_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/model/community/user_brief_model.dart';

class CommunityModel {
  String? checkAt; //审核时间
  String? cityName; //城市名
  String? title;
  int? commentNum; //评论数
  String? content; //动态内容
  List<CommunityInfoModel>? contents;
  String? createdAt; //创建时间
  int? dynamicId; //动态id
  int? dynamicType; //动态类型:1-图文 2-视频
  int? dynamicImgType; //动态图片类型：1-短图，2-长图
  List<String>? dynamicImg; //动态图片
  CreatorModel? creator;
  CommentDynamicModel? commentVo;
  int? fakeLikes; //伪造点赞次数
  int? likes;
  int? favorites;
  int? realLikes; //真实点赞次数
  int? watchNum;
  bool? isLike; //是否点赞
  bool? isFavorite; //是否收藏
  bool? isAttention; // 是否关注
  bool? isUnlock; // 是否解锁
  bool? isUpUser; // 是否UP主
  bool? canWatch; // 是否能看
  bool? tipEnable; // 是否可打赏
  bool? topDynamic; // 状态：true-置顶 false-不置顶
  List<UserBriefModel>? tipUsers;
  int? tipUserNum; // 打赏人数量
  double? gold; //价格
  double? imgHeight; //图片高度
  double? imgWidth; // 图片宽度
  int? status; //状态：1-未审核 2-已通过 3-已拒绝
  String? notPass; //审核不通过原因
  int? jumpType; //跳转类型 1、内部跳转 2、外部跳转
  String? jumpUrl; //跳转地址
  int? topSortNum; //置顶排序（大于0显示置顶标识）
  double? price;
  int? reasonType; //1-vip 2-付费
  List<String>? topicNames; // 话题
  int? dynamicMark; // 0-免费，1-vip，2-付费

  String get coverImg {
    if (contents == null || contents!.isEmpty) return '';
    for (final e in contents!) {
      var img = e.images?.firstOrNull;
      if (img != null && img.isNotEmpty) return img;
      img = e.video?.coverImg;
      if (img != null && img.isNotEmpty) return img;
      img = e.image;
      if (img != null && img.isNotEmpty) return img;
    }
    return '';
  }

  CommunityModel({
    this.checkAt,
    this.cityName,
    this.title,
    this.commentNum,
    this.content,
    this.contents,
    this.createdAt,
    this.dynamicId,
    this.dynamicType,
    this.dynamicImgType,
    this.dynamicImg,
    this.creator,
    this.commentVo,
    this.fakeLikes,
    this.likes,
    this.favorites,
    this.realLikes,
    this.watchNum,
    this.isLike,
    this.isFavorite,
    this.isAttention,
    this.isUnlock,
    this.isUpUser,
    this.canWatch,
    this.tipEnable,
    this.tipUserNum,
    this.tipUsers,
    this.topDynamic,
    this.gold,
    this.imgHeight,
    this.imgWidth,
    this.status,
    this.notPass,
    this.jumpType,
    this.jumpUrl,
    this.topSortNum,
    this.price,
    this.reasonType,
    this.topicNames,
    this.dynamicMark,
  });

  List<CommunityInfoModel> get videoContents =>
      contents?.where((e) => e.isVideo).toList() ?? [];

  // 最多一个video
  CommunityInfoModel? get videoContent => videoContents.firstOrNull;

  bool get hasVideo => videoContent != null;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('checkAt', checkAt)
      ..put('cityName', cityName)
      ..put('title', title)
      ..put('commentNum', commentNum)
      ..put('content', content)
      ..put('contents', contents)
      ..put('createdAt', createdAt)
      ..put('dynamicId', dynamicId)
      ..put('dynamicType', dynamicType)
      ..put('dynamicImgType', dynamicImgType)
      ..put('dynamicImg', dynamicImg)
      ..put('creator', creator)
      ..put('commentVo', commentVo)
      ..put('fakeLikes', fakeLikes)
      ..put('likes', likes)
      ..put('favorites', favorites)
      ..put('realLikes', realLikes)
      ..put('watchNum', watchNum)
      ..put('isLike', isLike)
      ..put('isFavorite', isFavorite)
      ..put('isAttention', isAttention)
      ..put('isUnlock', isUnlock)
      ..put('isUpUser', isUpUser)
      ..put('canWatch', canWatch)
      ..put('tipEnable', tipEnable)
      ..put('tipUserNum', tipUserNum)
      ..put('tipUsers', tipUsers)
      ..put('topDynamic', topDynamic)
      ..put('gold', gold)
      ..put('imgHeight', imgHeight)
      ..put('imgWidth', imgWidth)
      ..put('status', status)
      ..put('notPass', notPass)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('topSortNum', topSortNum)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('topicNames', topicNames)
      ..put('dynamicMark', dynamicMark);
  }

  CommunityModel.fromJson(Map<String, dynamic> json) {
    checkAt = json.asString('checkAt');
    cityName = json.asString('cityName');
    title = json.asString('title');
    commentNum = json.asInt('commentNum');
    content = json.asString('content');
    contents =
        json.asList<CommunityInfoModel>('contents', CommunityInfoModel.toBean);
    createdAt = json.asString('createdAt');
    dynamicId = json.asInt('dynamicId');
    dynamicType = json.asInt('dynamicType');
    dynamicImgType = json.asInt('dynamicImgType');
    dynamicImg = json.asList<String>('dynamicImg');
    creator = json.asBean(
        'creator', (v) => CreatorModel.fromJson(Map<String, dynamic>.from(v)));
    commentVo = json.asBean('commentVo',
        (v) => CommentDynamicModel.fromJson(Map<String, dynamic>.from(v)));
    fakeLikes = json.asInt('fakeLikes');
    likes = json.asInt('likes');
    favorites = json.asInt('favorites');
    realLikes = json.asInt('realLikes');
    watchNum = json.asInt('watchNum');
    isLike = json.asBool('isLike');
    isFavorite = json.asBool('isFavorite');
    isAttention = json.asBool('isAttention');
    isUnlock = json.asBool('isUnlock');
    isUpUser = json.asBool('isUpUser');
    canWatch = json.asBool('canWatch');
    tipEnable = json.asBool('tipEnable');
    tipUserNum = json.asInt('tipUserNum');
    tipUsers =
        json.asList<UserBriefModel>('tipUsers', UserBriefModel.toBean);
    topDynamic = json.asBool('topDynamic');
    gold = json.asDouble('gold');
    imgHeight = json.asDouble('imgHeight');
    imgWidth = json.asDouble('imgWidth');
    status = json.asInt('status');
    notPass = json.asString('notPass');
    jumpType = json.asInt('jumpType');
    jumpUrl = json.asString('jumpUrl');
    topSortNum = json.asInt('topSortNum');
    price = json.asDouble('price');
    reasonType = json.asInt('reasonType');
    topicNames = json.asList<String>('topicNames');
    dynamicMark = json.asInt('dynamicMark');
  }

  static CommunityModel toBean(dynamic json) => CommunityModel.fromJson(json);
}
