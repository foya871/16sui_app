import 'dart:convert';
import 'package:flutter/foundation.dart';

class MeetFilterCriteriaModel {
  final List<PriceRange>? priceRange;
  final List<UserTag>? userTags;

  MeetFilterCriteriaModel({
    this.priceRange,
    this.userTags,
  });

  MeetFilterCriteriaModel copyWith({
    List<PriceRange>? priceRange,
    List<UserTag>? userTags,
  }) {
    return MeetFilterCriteriaModel(
      priceRange: priceRange ?? this.priceRange,
      userTags: userTags ?? this.userTags,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'priceRange': priceRange?.map((x) => x.toMap()).toList(),
      'userTags': userTags?.map((x) => x.toMap()).toList(),
    };
  }

  factory MeetFilterCriteriaModel.fromMap(Map<String, dynamic> map) {
    return MeetFilterCriteriaModel(
      priceRange: map['priceRange'] != null
          ? List<PriceRange>.from(
              (map['priceRange'] as List).map(
                (x) => PriceRange.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      userTags: map['userTags'] != null
          ? List<UserTag>.from(
              (map['userTags'] as List).map(
                (x) => UserTag.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory MeetFilterCriteriaModel.fromJson(String source) =>
      MeetFilterCriteriaModel.fromMap(json.decode(source));

  @override
  String toString() =>
      'MeetFilterCriteriaModel(priceRange: $priceRange, userTags: $userTags)';

  @override
  bool operator ==(covariant MeetFilterCriteriaModel other) {
    if (identical(this, other)) return true;
    return listEquals(other.priceRange, priceRange) &&
        listEquals(other.userTags, userTags);
  }

  @override
  int get hashCode => priceRange.hashCode ^ userTags.hashCode;
}

class PriceRange {
  final String? desc;
  final double? endPrice;
  final double? startPrice;

  PriceRange({
    this.desc,
    this.endPrice,
    this.startPrice,
  });

  PriceRange copyWith({
    String? desc,
    double? endPrice,
    double? startPrice,
  }) {
    return PriceRange(
      desc: desc ?? this.desc,
      endPrice: endPrice ?? this.endPrice,
      startPrice: startPrice ?? this.startPrice,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'desc': desc,
      'endPrice': endPrice,
      'startPrice': startPrice,
    };
  }

  factory PriceRange.fromMap(Map<String, dynamic> map) {
    return PriceRange(
      desc: map['desc'] as String?,
      endPrice:
          map['endPrice'] != null ? (map['endPrice'] as num).toDouble() : null,
      startPrice: map['startPrice'] != null
          ? (map['startPrice'] as num).toDouble()
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PriceRange.fromJson(String source) =>
      PriceRange.fromMap(json.decode(source));

  @override
  String toString() =>
      'PriceRange(desc: $desc, endPrice: $endPrice, startPrice: $startPrice)';

  @override
  bool operator ==(covariant PriceRange other) {
    if (identical(this, other)) return true;
    return other.desc == desc &&
        other.endPrice == endPrice &&
        other.startPrice == startPrice;
  }

  @override
  int get hashCode => desc.hashCode ^ endPrice.hashCode ^ startPrice.hashCode;
}

class UserTag {
  final String? tagName;
  final int? type;

  UserTag({
    this.tagName,
    this.type,
  });

  UserTag copyWith({
    String? tagName,
    int? type,
  }) {
    return UserTag(
      tagName: tagName ?? this.tagName,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'tagName': tagName,
      'type': type,
    };
  }

  factory UserTag.fromMap(Map<String, dynamic> map) {
    return UserTag(
      tagName: map['tagName'] as String?,
      type: map['type'] as int?,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserTag.fromJson(String source) =>
      UserTag.fromMap(json.decode(source));

  @override
  String toString() => 'UserTag(tagName: $tagName, type: $type)';

  @override
  bool operator ==(covariant UserTag other) {
    if (identical(this, other)) return true;
    return other.tagName == tagName && other.type == type;
  }

  @override
  int get hashCode => tagName.hashCode ^ type.hashCode;
}
