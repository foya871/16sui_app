/// gameCollectionId : 17
/// gameCollectionName : "角色扮演"

class AdultGameModel {
  AdultGameModel({
    int? gameCollectionId,
    String? gameCollectionName,
  }) {
    _gameCollectionId = gameCollectionId;
    _gameCollectionName = gameCollectionName;
  }

  AdultGameModel.fromJson(dynamic json) {
    _gameCollectionId = json['gameCollectionId'];
    _gameCollectionName = json['gameCollectionName'];
  }

  int? _gameCollectionId;
  String? _gameCollectionName;

  AdultGameModel copyWith({
    int? gameCollectionId,
    String? gameCollectionName,
  }) =>
      AdultGameModel(
        gameCollectionId: gameCollectionId ?? _gameCollectionId,
        gameCollectionName: gameCollectionName ?? _gameCollectionName,
      );

  int? get gameCollectionId => _gameCollectionId;

  String? get gameCollectionName => _gameCollectionName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['gameCollectionId'] = _gameCollectionId;
    map['gameCollectionName'] = _gameCollectionName;
    return map;
  }
}
