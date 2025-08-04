import 'package:years_old_16/model/community/community_model.dart';

import '../../model/arround/query_model.dart';
import '../../utils/enum.dart';

class QueryEvent {
  QueryModel queryModel;
  QueryEvent(this.queryModel);
}

class LocationEvent {
  int loadType;
  String provinces;
  String cityName;
  LocationEvent(this.loadType, this.provinces, this.cityName);
}

class ClearLocationEvent {
  int loadType;
  String cityName;
  ClearLocationEvent(this.loadType, this.cityName);
}

class BloggerRefreshEvent {
  String tabName;
  BloggerRefreshEvent(this.tabName);
}

class VideoLayoutEvent {
  VideoLayout layout;
  VideoLayoutEvent(this.layout);
}

class ClearMessageEvent {
  int conversationId;
  bool clearConversation;
  ClearMessageEvent(this.conversationId, this.clearConversation);
}

class ShortPlayerPageChangeEvent {
  int dynamicId;
  CommunityModel? detail;
  ShortPlayerPageChangeEvent(this.dynamicId, this.detail);
}

class ShortPlayerDetailLoadedEvent {
  CommunityModel detail;
  ShortPlayerDetailLoadedEvent(this.detail);
}

class EditClassifyEvent {}

class isVerticalEvent {}

class UserAttentionEvent {
  final int userId;
  final bool attention;
  UserAttentionEvent(this.userId, {required this.attention});
}

class VideoCommentEditEvent {}
