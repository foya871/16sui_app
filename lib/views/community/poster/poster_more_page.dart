import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/poster_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/community/poster/poster_cell.dart';

class PosterMorePage extends StatefulWidget {
  const PosterMorePage({super.key});

  @override
  State createState() => _PosterMorePageState();
}

class _PosterMorePageState extends State<PosterMorePage> {
  final _pageSize = 40;
  final PagingController<int, PosterModel> _pagingController =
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
    List<PosterModel>? result = await Api.getPosterList(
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
        if (item.lastDynamic != null && item.lastDynamic!.dynamicType == 2) {
          list.add(item.lastDynamic!);
        }
      }
      communityList = list;

      var list02 = <CommunityModel>[];
      for (final item in _pagingController.itemList!) {
        if ((item.lastDynamic != null && (item.lastDynamic!.dynamicType != 3 && item.lastDynamic!.dynamicType != 4))) {
          list02.add(item.lastDynamic!);
        }
      }
      postList = list02;
    }
  }

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        centerTitle: true,
    leading: IconButton(
      icon: const Icon(
        Icons.arrow_back_ios,
        color: COLOR.black,
      ),
      onPressed: () => Get.back(),
    ),
        title: Text(
          '官方认证',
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
          child: PagedListView<int, PosterModel>(
            padding: EdgeInsets.only(top: 0.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<PosterModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return PosterCell(model: item, communityList: communityList, postList: postList);
              },
            ),
          ),
        ),
      ),
    );
  }
}
