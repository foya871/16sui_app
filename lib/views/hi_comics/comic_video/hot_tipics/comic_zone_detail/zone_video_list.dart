import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/play/video_info_model.dart';
import '../../comic_video_cell.dart';

class ZoneVideoListPage extends StatefulWidget {
  ZoneVideoListPage({super.key, this.zoneId, this.tags, this.sortType});
  int? zoneId;
  int? tags;
  int? sortType;

  @override
  State<ZoneVideoListPage> createState() => _ZoneVideoListPageState();
}

class _ZoneVideoListPageState extends State<ZoneVideoListPage> {
  final _pageSize = 20;
  final PagingController<int, VideoInfoModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _getVideoList(pageKey);
    });
    super.initState();
  }

  Future<void> _getVideoList(int page) async {
    final resp = await Api.queryCartoonList(
      page: page,
      pageSize: _pageSize,
      zoneId: widget.zoneId,
      sortType: widget.sortType,
    );
    if (resp.length < _pageSize) {
      _pagingController.appendLastPage(resp);
    } else {
      _pagingController.appendPage(resp, page + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
        onRefresh: () async {
          _pagingController.refresh();
        },
        child: PagedGridView<int, VideoInfoModel>(
          pagingController: _pagingController,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 列数
            childAspectRatio: 174 / 145, // 宽高比
            mainAxisSpacing: 10.w, // 主轴间距
            crossAxisSpacing: 7.w, // 交叉轴间距
          ),
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (context, item, index) {
              return ComicVideoCell(model: item);
            },
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          ),
        ));
  }

  @override
  void dispose() {
    super.dispose();
    _pagingController.dispose();
  }
}
