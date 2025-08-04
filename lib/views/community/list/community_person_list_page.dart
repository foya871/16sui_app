import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/views/community/list/community_person_cell.dart';

class CommunityPersonListPage extends StatefulWidget {
  const CommunityPersonListPage({
    super.key,
    required this.userId,
  });

  final int userId;

  @override
  State createState() => _CommunityPersonListPageState();
}

class _CommunityPersonListPageState extends State<CommunityPersonListPage> {
  final _pageSize = 40;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);

  var communityList = <CommunityModel>[];
  var postList = <CommunityModel>[];

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommunityModel>? result = await Api.getPersonDynamicList(
      userId: widget.userId,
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

    if (_pagingController.itemList != null) {
      var list = <CommunityModel>[];
      for (final item in _pagingController.itemList!) {
        if (item.dynamicType == 2) {
          list.add(item);
        }
      }
      communityList = list;

      var list02 = <CommunityModel>[];
      for (final item in _pagingController.itemList!) {
        if (item.dynamicType != 3 && item.dynamicType != 4) {
          list02.add(item);
        }
      }
      postList = list02;
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return CommunityPersonCell(
                model: item,
                communityList: communityList,
                postList: postList,
              );
            },
          ),
        ),
      ),
    );
  }
}
