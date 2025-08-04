import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/enum.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_base.dart';
import '../../../../model/comics/comics_book.dart';

class ComicRankChildController
    extends BaseRefreshSimpleController<ComicsBookModel> {
  final _pageSize = 20;
  final ComicRankType type;
  final int index;

  ComicRankChildController({required this.type, required this.index});

  @override
  bool get useObs => true;

  Future<List<ComicsBookModel>?> getRequestResult({
    required int page,
  }) async {
    return Api.getComicsRankList(type: type, page: page, pageSize: _pageSize);
  }

  @override
  void onReady() {
    super.onReady();
    onRefresh();
  }

  @override
  Future<List<ComicsBookModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return getRequestResult(page: page);
  }

  @override
  bool noMoreChecker(List<ComicsBookModel> resp) {
    return resp.length < _pageSize;
  }
}
