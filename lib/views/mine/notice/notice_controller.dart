import 'package:get/get.dart';
import 'package:years_old_16/utils/enum.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/application/application_classify_model.dart';
import '../../../model/application/application_partner_child_model.dart';
import '../../../model/notice/notice_model.dart';

class NoticeController
    extends BaseRefreshSimpleController<NoticeModel> {
  final int _pageSize = 20;

  @override
  bool get useObs => true;

  @override
  Future<List<NoticeModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final list = await Api.getNoticeList(
      informationType: NoticeType.notice,
      page: page,
      pageSize: _pageSize,
    );
    return list;
  }

  @override
  bool noMoreChecker(List<NoticeModel> resp) {
    return resp.length < _pageSize;
  }
}
