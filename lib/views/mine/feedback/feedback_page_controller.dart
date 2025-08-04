import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';

class FeedbackPageController extends GetxController {
  TextEditingController textEditingController = TextEditingController();

  List<String> images = [];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  submitFeedback() {
    final String text = textEditingController.text;
    if (text.isEmpty) {
      showToast('请输入反馈内容');
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.submitFeedback(content: text, images: images).then((response) {
            if (response) {
              showToast('提交成功');
              Get.back();
            }
          });
        });
  }
}
