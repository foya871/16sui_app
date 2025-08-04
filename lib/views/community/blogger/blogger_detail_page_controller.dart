import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/user/user_info_model.dart';

class BloggerDetailPageController extends GetxController{
  var userId = 0.obs;
  var userInfo = UserInfo.fromJson({}).obs;

  @override
  void onReady() {
    super.onReady();
    if (Get.parameters.isNotEmpty) {
      userId.value = int.tryParse(Get.parameters['userId'] ?? '') ?? 0;
      getUserInfo(userId.value);
    }
  }

  Future getUserInfo(int userId) async {
    final result = await Api.getUserInfo(
      userId: userId,
    );

    if (result != null) {
      userInfo.value = result;
    }
  }

  Future bloggerAttention(int toUserId, bool isAttention) async {
    final result = await Api.bloggerAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );

    if (result) {
      userInfo.update((data) {
        data?.attentionHe = !isAttention;
      });
      userInfo.refresh();
    }
  }
}