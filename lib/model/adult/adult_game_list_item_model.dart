/// gameId : 175
/// gameName : "魔法历险记V0.12「PC+安卓」"
/// coverPicture : "image/79/sm/8d/mh/87a6cbbd0b444890aea63635a05e8f42.jpg"
/// gameIntroduction : "你扮演年轻魔术师梅林的角色。 他出生在一个古老而有影响力的家庭，其成员一直是法师议会的成员。 但由于他从出生起就被给予太多，他不再努力发展自己，不再履行议会的任务，过着放荡不羁的生活方式。 但它不可能永远持续下去。他被一名理事会成员发现，并被说服走正确的道路。 也许梅林会开始纠正，但对女性和冒险的渴望并没有在任何地方消失。"
/// publicityList : ["image/fn/3l/yz/zl/1c52aa104fad452589f048d6eb803daf.jpg","image/ty/2o/ia/oo/ae93536ba9284978ba408a962cf8f50d.gif","image/uf/eu/v9/fo/7691daf6899e46a1bb0d67eb8b4a7941.jpg","image/py/na/0f/04/b77ce976691b4bf0a7125bd595854892.gif","image/x4/58/nt/sk/5d59aacfbd384d35a6af07d8aa5efc6c.gif"]
/// priceGold : 5
/// tag : null
/// gameCollectionIds : [17]
/// downUrl : "https://share.weiyun.com/boGpFGOu 密码：6n4e9y"
/// pcDownUrl : "https://pan.baidu.com/s/1f2kFiP1JWGJSdBIWeayzDQ?pwd=s7g4"
/// hostType : [1,2]
/// gameLastVersion : "0.1"
/// buyNum : 425
/// isLock : false
/// isLockCheatNum : false
/// cheatNum : "bmgh5VDRX"
/// cheatNumPrice : 2
/// isFavorite : false
/// hasCheatNum : false
/// gameVersion : "0.1"

class AdultGameListItemModel {
  AdultGameListItemModel({
      int? gameId, 
      String? gameName, 
      String? coverPicture, 
      String? gameIntroduction, 
      List<String>? publicityList, 
      int? priceGold, 
      dynamic tag, 
      List<int>? gameCollectionIds, 
      String? downUrl, 
      String? pcDownUrl, 
      List<int>? hostType, 
      String? gameLastVersion, 
      int? buyNum, 
      bool? isLock, 
      bool? isLockCheatNum, 
      String? cheatNum, 
      int? cheatNumPrice, 
      bool? isFavorite, 
      bool? hasCheatNum, 
      String? gameVersion,}){
    _gameId = gameId;
    _gameName = gameName;
    _coverPicture = coverPicture;
    _gameIntroduction = gameIntroduction;
    _publicityList = publicityList;
    _priceGold = priceGold;
    _tag = tag;
    _gameCollectionIds = gameCollectionIds;
    _downUrl = downUrl;
    _pcDownUrl = pcDownUrl;
    _hostType = hostType;
    _gameLastVersion = gameLastVersion;
    _buyNum = buyNum;
    _isLock = isLock;
    _isLockCheatNum = isLockCheatNum;
    _cheatNum = cheatNum;
    _cheatNumPrice = cheatNumPrice;
    _isFavorite = isFavorite;
    _hasCheatNum = hasCheatNum;
    _gameVersion = gameVersion;
}

  AdultGameListItemModel.fromJson(dynamic json) {
    _gameId = json['gameId'];
    _gameName = json['gameName'];
    _coverPicture = json['coverPicture'];
    _gameIntroduction = json['gameIntroduction'];
    _publicityList = json['publicityList'] != null ? json['publicityList'].cast<String>() : [];
    _priceGold = json['priceGold'];
    _tag = json['tag'];
    _gameCollectionIds = json['gameCollectionIds'] != null ? json['gameCollectionIds'].cast<int>() : [];
    _downUrl = json['downUrl'];
    _pcDownUrl = json['pcDownUrl'];
    _hostType = json['hostType'] != null ? json['hostType'].cast<int>() : [];
    _gameLastVersion = json['gameLastVersion'];
    _buyNum = json['buyNum'];
    _isLock = json['isLock'];
    _isLockCheatNum = json['isLockCheatNum'];
    _cheatNum = json['cheatNum'];
    _cheatNumPrice = json['cheatNumPrice'];
    _isFavorite = json['isFavorite'];
    _hasCheatNum = json['hasCheatNum'];
    _gameVersion = json['gameVersion'];
  }
  int? _gameId;
  String? _gameName;
  String? _coverPicture;
  String? _gameIntroduction;
  List<String>? _publicityList;
  int? _priceGold;
  dynamic _tag;
  List<int>? _gameCollectionIds;
  String? _downUrl;
  String? _pcDownUrl;
  List<int>? _hostType;
  String? _gameLastVersion;
  int? _buyNum;
  bool? _isLock;
  bool? _isLockCheatNum;
  String? _cheatNum;
  int? _cheatNumPrice;
  bool? _isFavorite;
  bool? _hasCheatNum;
  String? _gameVersion;
AdultGameListItemModel copyWith({  int? gameId,
  String? gameName,
  String? coverPicture,
  String? gameIntroduction,
  List<String>? publicityList,
  int? priceGold,
  dynamic tag,
  List<int>? gameCollectionIds,
  String? downUrl,
  String? pcDownUrl,
  List<int>? hostType,
  String? gameLastVersion,
  int? buyNum,
  bool? isLock,
  bool? isLockCheatNum,
  String? cheatNum,
  int? cheatNumPrice,
  bool? isFavorite,
  bool? hasCheatNum,
  String? gameVersion,
}) => AdultGameListItemModel(  gameId: gameId ?? _gameId,
  gameName: gameName ?? _gameName,
  coverPicture: coverPicture ?? _coverPicture,
  gameIntroduction: gameIntroduction ?? _gameIntroduction,
  publicityList: publicityList ?? _publicityList,
  priceGold: priceGold ?? _priceGold,
  tag: tag ?? _tag,
  gameCollectionIds: gameCollectionIds ?? _gameCollectionIds,
  downUrl: downUrl ?? _downUrl,
  pcDownUrl: pcDownUrl ?? _pcDownUrl,
  hostType: hostType ?? _hostType,
  gameLastVersion: gameLastVersion ?? _gameLastVersion,
  buyNum: buyNum ?? _buyNum,
  isLock: isLock ?? _isLock,
  isLockCheatNum: isLockCheatNum ?? _isLockCheatNum,
  cheatNum: cheatNum ?? _cheatNum,
  cheatNumPrice: cheatNumPrice ?? _cheatNumPrice,
  isFavorite: isFavorite ?? _isFavorite,
  hasCheatNum: hasCheatNum ?? _hasCheatNum,
  gameVersion: gameVersion ?? _gameVersion,
);
  int? get gameId => _gameId;
  String? get gameName => _gameName;
  String? get coverPicture => _coverPicture;
  String? get gameIntroduction => _gameIntroduction;
  List<String>? get publicityList => _publicityList;
  int? get priceGold => _priceGold;
  dynamic get tag => _tag;
  List<int>? get gameCollectionIds => _gameCollectionIds;
  String? get downUrl => _downUrl;
  String? get pcDownUrl => _pcDownUrl;
  List<int>? get hostType => _hostType;
  String? get gameLastVersion => _gameLastVersion;
  int? get buyNum => _buyNum;
  bool? get isLock => _isLock;
  bool? get isLockCheatNum => _isLockCheatNum;
  String? get cheatNum => _cheatNum;
  int? get cheatNumPrice => _cheatNumPrice;
  bool? get isFavorite => _isFavorite;
  bool? get hasCheatNum => _hasCheatNum;
  String? get gameVersion => _gameVersion;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['gameId'] = _gameId;
    map['gameName'] = _gameName;
    map['coverPicture'] = _coverPicture;
    map['gameIntroduction'] = _gameIntroduction;
    map['publicityList'] = _publicityList;
    map['priceGold'] = _priceGold;
    map['tag'] = _tag;
    map['gameCollectionIds'] = _gameCollectionIds;
    map['downUrl'] = _downUrl;
    map['pcDownUrl'] = _pcDownUrl;
    map['hostType'] = _hostType;
    map['gameLastVersion'] = _gameLastVersion;
    map['buyNum'] = _buyNum;
    map['isLock'] = _isLock;
    map['isLockCheatNum'] = _isLockCheatNum;
    map['cheatNum'] = _cheatNum;
    map['cheatNumPrice'] = _cheatNumPrice;
    map['isFavorite'] = _isFavorite;
    map['hasCheatNum'] = _hasCheatNum;
    map['gameVersion'] = _gameVersion;
    return map;
  }

}