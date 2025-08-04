

class HomeAnnModle {
  HomeAnnModle({
      num? annId, 
      String? annJumpUrl, 
      num? annType, 
      String? createdAt, 
      String? creator, 
      num? jumpType, 
      String? name, 
      bool? status, 
      String? updatedAt,}){
    _annId = annId;
    _annJumpUrl = annJumpUrl;
    _annType = annType;
    _createdAt = createdAt;
    _creator = creator;
    _jumpType = jumpType;
    _name = name;
    _status = status;
    _updatedAt = updatedAt;
}

  HomeAnnModle.fromJson(dynamic json) {
    _annId = json['annId'];
    _annJumpUrl = json['annJumpUrl'];
    _annType = json['annType'];
    _createdAt = json['createdAt'];
    _creator = json['creator'];
    _jumpType = json['jumpType'];
    _name = json['name'];
    _status = json['status'];
    _updatedAt = json['updatedAt'];
  }
  num? _annId;
  String? _annJumpUrl;
  num? _annType;
  String? _createdAt;
  String? _creator;
  num? _jumpType;
  String? _name;
  bool? _status;
  String? _updatedAt;
HomeAnnModle copyWith({  num? annId,
  String? annJumpUrl,
  num? annType,
  String? createdAt,
  String? creator,
  num? jumpType,
  String? name,
  bool? status,
  String? updatedAt,
}) => HomeAnnModle(  annId: annId ?? _annId,
  annJumpUrl: annJumpUrl ?? _annJumpUrl,
  annType: annType ?? _annType,
  createdAt: createdAt ?? _createdAt,
  creator: creator ?? _creator,
  jumpType: jumpType ?? _jumpType,
  name: name ?? _name,
  status: status ?? _status,
  updatedAt: updatedAt ?? _updatedAt,
);
  num? get annId => _annId;
  String? get annJumpUrl => _annJumpUrl;
  num? get annType => _annType;
  String? get createdAt => _createdAt;
  String? get creator => _creator;
  num? get jumpType => _jumpType;
  String? get name => _name;
  bool? get status => _status;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['annId'] = _annId;
    map['annJumpUrl'] = _annJumpUrl;
    map['annType'] = _annType;
    map['createdAt'] = _createdAt;
    map['creator'] = _creator;
    map['jumpType'] = _jumpType;
    map['name'] = _name;
    map['status'] = _status;
    map['updatedAt'] = _updatedAt;
    return map;
  }

}