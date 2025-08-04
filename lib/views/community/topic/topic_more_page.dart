import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/community/topic/topic_cell.dart';

class TopicMorePage extends StatefulWidget {
  const TopicMorePage({
    super.key,
    required this.classify,
  });

  final String classify;

  @override
  State createState() => _TopicMorePageState();
}

class _TopicMorePageState extends State<TopicMorePage> {
  final _pageSize = 40;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommunityTopicModel>? result = await Api.getTopic(
      classify: widget.classify ?? '',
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
          '全部话题',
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
          child: PagedListView<int, CommunityTopicModel>(
            padding: EdgeInsets.only(top: 0.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<CommunityTopicModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return TopicCell(model: item);
              },
            ),
          ),
        ),
      ),
    );
  }
}
