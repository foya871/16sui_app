import 'dart:async';

import 'package:dio/dio.dart';

import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../http/api/api.dart';
import '../../../../model/community/community_model.dart';
import '../../../../utils/logger.dart';

class ShortVideoModel {
  final int index;
  final int dynamicId;
  CommunityModel? detail;
  Completer<CommunityModel?>? _detailCompleter;
  CancelToken? _cancelToken;

  ShortVideoModel(this.dynamicId, {required this.index});

  bool isFetchingDetail() {
    if (_detailCompleter == null) {
      fetchDetail();
    }
    return _detailCompleter!.isCompleted;
  }

  Future<CommunityModel?> fetchDetail({bool forceRetry = false}) {
    if (_detailCompleter == null) {
      detail = null;
      _cancelToken = CancelToken();
      _detailCompleter = Completer();
      Api.getDynamicInfo(
        dynamicId: dynamicId,
        cancelToken: _cancelToken,
      ).then((v) {
        detail = v;
        _detailCompleter!.complete(v);
        if (detail != null) {
          EventBusInst.fire(ShortPlayerDetailLoadedEvent(detail!));
        }
      });
      logger.d('开始加载动态详情  $dynamicId');
      return _detailCompleter!.future;
    } else {
      // 强制重试
      if (forceRetry) {
        _cancelToken?.cancel();
        _detailCompleter = null;
        return fetchDetail();
      }
    }
    return _detailCompleter!.future;
  }
}
