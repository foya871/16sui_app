import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:years_old_16/routes/routes.dart';

import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../model/comics/comics_station.dart';

class HomeComicMainChildController extends GetxController {
  final _pageSize = 30;
  RxList<ComicsStationModel> list = <ComicsStationModel>[].obs;
  RxList<ComicsBookModel> recordList = <ComicsBookModel>[].obs;

  @override
  void onReady() {
    super.onReady();

    requestWatchRecord();
    requestComicsStation();
  }

  void requestWatchRecord() async {
    recordList.value = await Api.getWatchRecord(page: 1, pageSize: _pageSize);
    recordList.refresh();
  }

  void requestComicsStation() async {
    list.value = await Api.getComicsStations();
    list.refresh();
  }

  bool get haveRecord => recordList.value.isNotEmpty;

  void toChannel(int? stationId, String? title) {
    Get.toComicStationMore(stationId: stationId ?? 0, title: title ?? "");
  }
}
