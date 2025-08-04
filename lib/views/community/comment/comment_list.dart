import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/views/community/comment/comment_item.dart';

class CommentList extends StatefulWidget {
  const CommentList({
    super.key,
    required this.dynamicId,
    this.parentId,
    required this.reply,
    required this.success,
  });

  final int dynamicId;
  final int? parentId;
  final Function reply;
  final Function success;

  @override
  State<StatefulWidget> createState() => _CommentList();
}

class _CommentList extends State<CommentList> {
  final _pageSize = 100;
  final PagingController<int, CommentDynamicModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  void didUpdateWidget(CommentList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dynamicId != widget.dynamicId) {
      _pagingController.refresh();
      _initListData(1);
    }
  }

  Future _initListData(int pageKey) async {
    List<CommentDynamicModel>? result = await Api.getCommentList(
      dynamicId: widget.dynamicId,
      parentId: widget.parentId ?? 0,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;


    final ads = AdUtils().getAdLoadInOrder(AdApiType.COMMENT_TEXT);
    if (ads.isNotEmpty) {
      final models = ads.map((e) => CommentDynamicModel.fromAd(e)).toList();
      models.forEachIndexed((index, e) => result?.insert(0, e));
    }

    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }

    if (_pagingController.itemList != null &&
        _pagingController.itemList!.isNotEmpty) {
      widget.success();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PagedSliverList(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<CommentDynamicModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, value, index) {
          return CommentItem(
            comment: value,
            dynamicId: widget.dynamicId,
            reply: (CommentSendModel v, String nick) {
              widget.reply(v, nick);
            },
          ).marginOnly(bottom: 20.w);
        }));
  }
}
