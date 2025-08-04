import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/reward_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/community/reward/reward_record_cell.dart';
import 'package:years_old_16/views/community/reward/reward_record_cell02.dart';

class RewardRecordPage extends StatefulWidget{
  const RewardRecordPage({
    super.key,
    required this.dataType,
    this.dynamicId,
    this.userId,
  });

  final int dataType;
  final int? dynamicId;
  final int? userId;

  @override
  State createState() => _RewardRecordPageState();
}

class _RewardRecordPageState extends State<RewardRecordPage> {
  final _pageSize = 40;
  final PagingController<int, RewardModel> _pagingController =
  PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<RewardModel>? result = [];
    if (widget.dataType == 1) {
      result = await Api.getDynamicTipLeaderboard(
        dynamicId: widget.dynamicId ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 2) {
      result = await Api.getPosterTipLeaderboard(
        userId: widget.userId ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    }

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
      widget.dataType == 1
      ? '打赏记录'
      : '粉丝打赏榜',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: COLOR.black,
        fontSize: 18.w,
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
          child: PagedListView<int, RewardModel>(
            padding: EdgeInsets.only(top: 0.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<RewardModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return
                  widget.dataType == 1
                      ? RewardRecordCell(model: item, index: index)
                      : RewardRecordCell02(model: item, index: index);
              },
            ),
          ),
        ),
      ),
    );
  }
}