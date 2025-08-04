import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comic_comment_send_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/views/community/comics/comment/debounce_click.dart';


class CommentsPageController extends GetxController {

  ValueNotifier<bool> showComm = ValueNotifier(false);
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var community = CommunityModel.fromJson({}).obs;
  var params = ComicCommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;
  var image = ''.obs;
  final debounceClick = DebounceClick(milliseconds: 1000);

  final int dynamicId;

  CommentsPageController(this.dynamicId);

  @override
  void onClose() {
    commTextController.dispose();
    focusNode.dispose();
    showComm.dispose();
    defaultText.dispose();
    super.onClose();
  }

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
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );

    if (result) {
      int fakeLikes = community.value.fakeLikes ?? 0;
      if (isLike) {
        fakeLikes = fakeLikes - 1;
      } else {
        fakeLikes = fakeLikes + 1;
      }
      bool like = community.value.isLike ?? false;
      community.update((data) {
        data?.isLike = !like;
        data?.fakeLikes = fakeLikes;
      });
      community.refresh();
    }
  }

  Future handleComment() async {
    params.value.comicsId = dynamicId;
    params.value.content = commTextController.text;
    params.value.img = image.value;
    if (params.value.content!.isEmpty && params.value.img!.isEmpty) {
      EasyToast.show('评论内容与图片不能为空');
      return;
    }

    debounceClick.run(() async {
      final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.commicSaveComment(model: params.value);
        },
      );

      if (result) {
        params.value = ComicCommentSendModel.fromJson({
          'parentId': 0,
          'topId': 0,
        });
        EasyToast.show(!Get.find<UserService>().isVIP? "评论成功！":'评论成功,请等待审核!');
        if (Get.find<UserService>().isVIP) update();
      }
      params.value.content = '';
      params.value.img = '';
      commTextController.text = '';
      image.value = '';
      defaultText.value = '请输入…';
      focusNode.unfocus();
    });
  }



}