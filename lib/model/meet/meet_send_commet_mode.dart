/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-24 11:52:19
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-24 11:57:57
 * @FilePath: /dou_yin_jie_mi_app/lib/model/meet/meet_send_commet_mode.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:convert';

class MeetSendCommentModel {
  String content;
  String img;
  int meetUserId;
  int parentId;
  int topId;
  MeetSendCommentModel({
    required this.content,
    required this.img,
    required this.meetUserId,
    required this.parentId,
    required this.topId,
  });

  MeetSendCommentModel copyWith({
    String? content,
    String? img,
    int? meetUserId,
    int? parentId,
    int? topId,
  }) {
    return MeetSendCommentModel(
      content: content ?? this.content,
      img: img ?? this.img,
      meetUserId: meetUserId ?? this.meetUserId,
      parentId: parentId ?? this.parentId,
      topId: topId ?? this.topId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'img': img,
      'meetUserId': meetUserId,
      'parentId': parentId,
      'topId': topId,
    };
  }

  factory MeetSendCommentModel.fromMap(Map<String, dynamic> map) {
    return MeetSendCommentModel(
      content: map['content'] as String,
      img: map['img'] as String,
      meetUserId: map['meetUserId'].toInt() as int,
      parentId: map['parentId'].toInt() as int,
      topId: map['topId'].toInt() as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetSendCommentModel.fromJson(String source) =>
      MeetSendCommentModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'MeetSendCommentModel(content: $content, img: $img, meetUserId: $meetUserId, parentId: $parentId, topId: $topId)';
  }

  @override
  bool operator ==(covariant MeetSendCommentModel other) {
    if (identical(this, other)) return true;

    return other.content == content &&
        other.img == img &&
        other.meetUserId == meetUserId &&
        other.parentId == parentId &&
        other.topId == topId;
  }

  @override
  int get hashCode {
    return content.hashCode ^
        img.hashCode ^
        meetUserId.hashCode ^
        parentId.hashCode ^
        topId.hashCode;
  }
}
