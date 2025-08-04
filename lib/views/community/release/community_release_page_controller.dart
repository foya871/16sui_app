import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_release_model.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';
import 'package:years_old_16/model/community/community_video_model.dart';

class CommunityReleasePageController extends GetxController{
  var topics = <CommunityTopicModel>[].obs;
  var video = CommunityVideoModel.fromJson({}).obs;
  var communityRelease = CommunityReleaseModel.fromJson({}).obs;

  FocusNode titleFocusNode = FocusNode();
  TextEditingController titleEditingController = TextEditingController();
  FocusNode contentFocusNode = FocusNode();
  TextEditingController contentEditingController = TextEditingController();
  FocusNode priceFocusNode = FocusNode();
  TextEditingController priceEditingController = TextEditingController();
  var priceInputFormatter =
  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'));

  @override
  void onClose() {
    titleFocusNode.dispose();
    titleEditingController.dispose();
    contentFocusNode.dispose();
    contentEditingController.dispose();
    priceFocusNode.dispose();
    priceEditingController.dispose();
    super.onClose();
  }

  Future addTopic(List<CommunityTopicModel> list) async {
    topics.value = list;

    var communityTopics = <String>[];
    for (int i = 0; i < list.length; i++) {
      if (list[i].name!.isNotEmpty) {
        communityTopics.add(list[i].name ?? '');
      }
    }
    communityRelease.value.topicNames = communityTopics;
  }

  Future addImages(List<String> images) async {
    communityRelease.value.images = images;
  }

  Future addVideo(Map map) async {
    video.value.id = map["id"];
    video.value.playTime = map["playTime"];
    video.value.videoUrl = map["uri"];
    video.value.title = map["title"];
    communityRelease.value.video = video.value;
  }

  Future release() async {
    if (titleEditingController.text.isEmpty) {
      EasyToast.show('请输入标题');
      return;
    }

    if (topics.isEmpty) {
      EasyToast.show('请选择话题');
      return;
    }

    communityRelease.value.title = titleEditingController.text;

    if (contentEditingController.text.isNotEmpty) {
      communityRelease.value.contentText = contentEditingController.text;
    }

    if (priceEditingController.text.isNotEmpty) {
      communityRelease.value.price =
          double.tryParse(priceEditingController.text) ?? 0.0;
    }

    final result = await Api.communityRelease(model: communityRelease.value);

    if (result) {
      EasyToast.show('发布成功');
      Get.back();
    } else {
      EasyToast.show('发布失败');
    }
  }
}