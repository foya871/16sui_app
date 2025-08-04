import 'package:json2dart_safe/json2dart.dart';

class ComicCommentSendModel {
  String? content;
  int? gossipId;
  String? img;
  int? parentId;
  int? topId;
  int? dynamicId;
  int? comicsId;
  int? fictionId;
  int? gameId;

  ComicCommentSendModel({
    this.content,
    this.gossipId,
    this.img,
    this.parentId,
    this.topId,
    this.dynamicId,
    this.comicsId,
    this.fictionId,
    this.gameId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('content', content)
      ..put('gossipId', gossipId)
      ..put('img', img)
      ..put('parentId', parentId)
      ..put('topId', topId)
      ..put('dynamicId', dynamicId)
      ..put('fictionId', fictionId)
      ..put('gameId', gameId)
      ..put('comicsId', comicsId);
  }

  ComicCommentSendModel.fromJson(Map<String, dynamic> json) {
    content = json.asString('content');
    gossipId = json.asInt('gossipId');
    img = json.asString('img');
    parentId = json.asInt('parentId');
    topId = json.asInt('topId');
    dynamicId = json.asInt('dynamicId');
    comicsId = json.asInt('comicsId');
    gameId = json.asInt('gameId');
    fictionId = json.asInt('fictionId');
  }

  static ComicCommentSendModel toBean(Map<String, dynamic> json) =>
      ComicCommentSendModel.fromJson(json);
}
