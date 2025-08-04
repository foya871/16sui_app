import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';

class TopicPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, CommunityTopicModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  ///获取话题列表
  getTopicData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.getMyTopicList(page: pageIndex).then((value) {
      if (value.isNotEmpty) {
        pagingController.appendPage(value, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage(value);
      }
    });
  }

  ///退出话题
  exitTopic({required String topicId}) {
    Api.exitTopic(topicId: topicId).then((value) {
      if (value) {
        pagingController.refresh();
      }
    });
  }
}
