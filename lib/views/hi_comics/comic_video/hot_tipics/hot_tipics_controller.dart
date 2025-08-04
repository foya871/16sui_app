import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/api/api.dart';

import 'comic_zone_model.dart';

class HotTipicsController extends GetxController {
  final PagingController<int, ComicZoneModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _fetchPage(pageKey);
    });
    // _fetchPage(1);
  }

  Future<void> _fetchPage(int pageKey) async {
    Api.getZoneList().then((list) {
      list.removeWhere((item) {
        return item.mark! == 1 || item.status == false;
      });
      pagingController.appendLastPage(list);
    });
  }

  @override
  void onClose() {
    pagingController.dispose();
    super.onClose();
  }
}
