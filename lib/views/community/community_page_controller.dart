import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/classify/classify_hot_model.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/model/community/community_classify_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/poster_model.dart';

class CommunityPageController extends GetxController
    with GetTickerProviderStateMixin {
  RxList<CommunityClassifyModel> tabs = <CommunityClassifyModel>[].obs;
  var hotTitles = <ClassifyHotModel>[].obs;
  var communityList = <CommunityModel>[].obs;
  var postList = <CommunityModel>[].obs;
  var posterList = <PosterModel>[].obs;

  late TabController tabController;
  late TabController childTabController = TabController(length: 3, vsync: this);
  var videoTabIndex = 0.obs;
  var videoTabs = ["全部", "最热", "最新"].obs;
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var params = CommentSendModel.fromJson({}).obs;

  var screenWidth = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });

    getCommunityClassify();
    getHotTitleList();
    getPosterHotList();
  }

  @override
  void onClose() {
    focusNode.dispose();
    commTextController.dispose();
    tabController.dispose();
    childTabController.dispose();
    showComm.dispose();
    defaultText.dispose();
    super.onClose();
  }

  Future getCommunityClassify() async {
    final result = await Api.getCommunityClassify();

    tabs.add(CommunityClassifyModel(name: '关注'));
    if (result != null) {
      tabs.addAll(result);
      tabs.add(CommunityClassifyModel(name: '直播'));
      tabController = TabController(length: tabs.length, vsync: this, initialIndex: 1);
      update();
    }
  }

  Future getHotTitleList() async {
    final result = await Api.getHotTitleList();

    if (result != null) {
      hotTitles.value = result;
    }
  }

  //花魁楼主
  Future getPosterHotList() async {
    final result = await Api.getPosterHotList();

    if (result != null) {
      posterList.value = result;
    }
  }


  Future addReply(int dynamicId, int parentId, int topId) async {
    if (commTextController.text.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      params.value.dynamicId = dynamicId;
      params.value.parentId = parentId;
      params.value.topId = topId;
      params.value.content = commTextController.text;
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      EasyToast.show('评论成功,请等待审核!');
      // ignore: empty_catches
    } catch (e) {}
    params.value.img = null;
    commTextController.text = '';
    focusNode.unfocus();
  }
}
