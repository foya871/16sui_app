import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/utils/m3u8_download/m3u8_download_record.dart';
import 'package:years_old_16/utils/m3u8_download/m3u8_downloader_manager.dart';

class DownloadPageController extends GetxController {
  final PagingController<int, M3u8DownloadRecord> pagingVideoController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    initData();
  }

  void initData() async {
    final records = M3u8DownloadManager.allRecordsByCreatedAtDesc.toList();
    pagingVideoController.appendLastPage(records);
  }
}
