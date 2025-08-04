import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/mine/fans_follower_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/utils.dart';

class FollowFanPageController extends GetxController {
  final userService = Get.find<UserService>();
  var title = "关注".obs;
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, FansFollowerModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  @override
  void onInit() {
    title.value = Get.arguments ?? "关注";
    if (title.value != '关注') {
      title.value = "${Utils.numFmt(userService.user.bu ?? 0)}粉丝";
    }
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.getFansFollowers(
      isFans: title.value == "关注" ? false : true,
      page: pageIndex,
    ).then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage([]);
      }
    });
  }
}
