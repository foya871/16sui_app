import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/model/novel/novel_model.dart';
import 'package:years_old_16/utils/logger.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/novel/novel_classify_model.dart';
import '../../../../model/novel/novel_tag_model.dart';
import '../../../../utils/enum.dart';

class ClassifyNovelController extends BaseRefreshSimpleController {
  //分类列表
  RxList<NovelClassifyModel> classifyList = <NovelClassifyModel>[].obs;

  //标签列表
  RxList<NovelTagModel> tagList = <NovelTagModel>[].obs;

  //分类列表
  RxList<ComicOrderType> typeList = ComicOrderType.values.obs;

  //连载分类
  RxList<ComicEndType> endList = ComicEndType.values.obs;

  //免费分类
  RxList<ComicMarkType> markList = ComicMarkType.values.obs;
  final _pageSize = 10;

  int currentClassifyId = 0;
  int currentTagId = 0;
  ComicOrderType currentType = ComicOrderType.all;
  ComicEndType currentEnd = ComicEndType.all;
  ComicMarkType currentMark = ComicMarkType.all;

  @override
  void onReady() {
    super.onReady();
    requestClassify();
    requestTags();
    updateTotalLabelWidth(2);
    updateTotalLabelWidth(3);
    updateTotalLabelWidth(4);
  }

  void requestClassify() async {
    var list = await Api.getNovelClassify();
    classifyList.clear();
    classifyList.add(NovelClassifyModel(classId: 0, title: "全部"));
    classifyList.addAll(list);
    classifyList.refresh();
    updateTotalLabelWidth(0);
  }

  void requestTags() async {
    var list = await Api.getNovelTags();
    tagList.clear();
    tagList.add(NovelTagModel(tagId: 0, title: "全部"));
    tagList.addAll(list);
    tagList.refresh();
    updateTotalLabelWidth(1);
  }

  String getTitle(int listIndex, int childIndex) {
    String title = "";
    switch (listIndex) {
      case 0:
        title = classifyList.value[childIndex].title ?? "";
        break;
      case 1:
        title = tagList.value[childIndex].title ?? "";
        break;
      case 2:
        title = typeList.value[childIndex].title;
        break;
      case 3:
        title = endList.value[childIndex].title;
        break;
      case 4:
        title = markList.value[childIndex].title;
        break;
    }
    return title;
  }

  bool isCurrent(int listIndex, int childIndex) {
    bool title = false;
    switch (listIndex) {
      case 0:
        title = classifyList.value[childIndex].classId == currentClassifyId;
        break;
      case 1:
        title = tagList.value[childIndex].tagId == currentTagId;
        break;
      case 2:
        title = typeList.value[childIndex] == currentType;
        break;
      case 3:
        title = endList.value[childIndex] == currentEnd;
        break;
      case 4:
        title = markList.value[childIndex] == currentMark;
        break;
    }
    return title;
  }

  RxList<dynamic> getListData(int listIndex) {
    RxList data = [].obs;
    switch (listIndex) {
      case 0:
        data = classifyList;
        break;
      case 1:
        data = tagList;
        break;
      case 2:
        data = typeList;
        break;
      case 3:
        data = endList;
        break;
      case 4:
        data = markList;
        break;
    }
    return data;
  }

  onTapLabel(int listIndex, int index) {
    switch (listIndex) {
      case 0:
        currentClassifyId = classifyList[index].classId ?? 0;
        classifyList.refresh();
        break;
      case 1:
        currentTagId = tagList[index].tagId ?? 0;
        tagList.refresh();
        break;
      case 2:
        currentType = typeList[index];
        typeList.refresh();
        break;
      case 3:
        currentEnd = endList[index];
        endList.refresh();
        break;
      case 4:
        currentMark = markList[index];
        markList.refresh();
        break;
    }
    logger.d('currentClassifyId = $currentClassifyId '
        'currentTagId = $currentTagId '
        'currentType = $currentType '
        'type = ${currentType.type} '
        'currentEnd = $currentEnd '
        'end =  = ${currentEnd.type}'
        'currentMark = $currentMark'
        'mark = ${currentMark.type}');
    onRefresh();
    // refreshController.callRefresh();
  }

  @override
  Future<List<NovelModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return getRequestResult(page: page);
  }

  @override
  bool get useObs => true;

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  Future<List<NovelModel>?> getRequestResult({
    required int page,
  }) async {
    return LoadingView.singleton.wrap(
        context: Get.context!,
        showing: true,
        asyncFunction: () async {
          var result = await Api.getNovelList(
              classId: currentClassifyId,
              tagId: currentTagId,
              orderType: currentType,
              comicsMark: currentMark.type,
              isEnd: currentEnd.type,
              page: page,
              pageSize: _pageSize);
          return result;
        });
  }

  ///  ---- 动态计算是否可以滚动相关代码 ----
  final Map<int, double> _labelWidthMap = {};

  double? screenWidth;

  bool getShouldScroll(int index) {
    final labelWidth = _labelWidthMap[index] ?? 0;
    debugPrint(
        'getShouldScroll  index = $index labelWidth = $labelWidth screenWidth = ${screenWidth}');
    return screenWidth != null && labelWidth > screenWidth!;
  }

  double getListTotalWidth(int listIndex) {
    return _labelWidthMap[listIndex] ?? 0;
  }

  void updateTotalLabelWidth(int listIndex) {
    List<String> data = [];

    switch (listIndex) {
      case 0:
        data = classifyList.map((item) => item.title ?? "").toList();
        break;
      case 1:
        data = tagList.map((item) => item.title ?? "").toList();
        break;
      case 2:
        data = typeList.map((item) => item.title ?? "").toList();
        break;
      case 3:
        data = endList.map((item) => item.title ?? "").toList();
        break;
      case 4:
        data = markList.map((item) => item.title ?? "").toList();
        break;
    }

    _labelWidthMap[listIndex] = _calculateTotalLabelWidth(data);
  }

  double _textWidth(String text, TextStyle style) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: double.infinity);
    return textPainter.size.width;
  }

  double _calculateTotalLabelWidth(List<String> data) {
    double total = 0;
    final style = TextStyle(fontSize: 14.w);
    for (var text in data) {
      total += _textWidth(text, style) + 15.w; // 每个文本宽 + 间距
    }
    return total;
  }
}
