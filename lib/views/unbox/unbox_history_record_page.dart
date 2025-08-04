import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/archive_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/unbox/unbox_record_cell.dart';

class UnboxHistoryRecordPage extends StatefulWidget {
  const UnboxHistoryRecordPage({super.key});

  @override
  State createState() => _UnboxHistoryRecordPageState();
}

class _UnboxHistoryRecordPageState extends State<UnboxHistoryRecordPage> {
  final _pageSize = 40;
  final PagingController<int, ArchiveModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<ArchiveModel>? result = await Api.getArchiveRecord(
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        centerTitle: true,
        title: Text(
          '历史记录',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: PagedListView<int, ArchiveModel>(
            padding: EdgeInsets.only(top: 5.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<ArchiveModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return UnboxRecordCell(model: item);
              },
            ),
          ),
        ),
      ),
    );
  }
}
