import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/logger.dart';

class SharePageController extends GetxController {
  final userService = Get.find<UserService>();

  var screenController = ScreenshotController();
  var url = ''.obs;
  var inviteCode = ''.obs;
  var domainFromUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
    inviteCode.value = userService.user.inviteCode ?? "";
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _getSharedLink();
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result == null) return;
      url.value = result.url ?? '';
      if (url.value.isEmpty) return '';
    } catch (e) {
      return null;
    }
  }
}
