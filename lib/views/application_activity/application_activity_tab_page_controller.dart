import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';

import '../../model/application/application_classify_model.dart';

class ApplicationActivityTabPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var isTabControllerReady = false.obs;
  late TabController tabController;
  late List<ApplicationClassifyModel> mList;

  //商务合作的字符串
  var contact = "".obs;

  @override
  void onInit() {
    requestData();
    super.onInit();
  }

  //请求数据
  void requestData() async {
    _requestTabData();
    _requestContact();

  }

  /// 获取分类列表
  _requestTabData() async {
    mList = await Api.fetchApplicationClassifyList();
    tabController = TabController(length: tabs.length, vsync: this);
    isTabControllerReady.value = true;

  }

  _requestContact() async {
    contact.value = await Api.getContact();
  }

  //获取tab
  List<Tab> get tabs =>
      mList.map((item) => Tab(text: item.classifyTitle)).toList();

  //对应tabId
  int getClassifyId(int index) {
    return mList[index].classifyId ?? 0;
  }
}
