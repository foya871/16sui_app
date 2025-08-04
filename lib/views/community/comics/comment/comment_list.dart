import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comic_comment_dynamic_model.dart';
import 'package:years_old_16/model/comment/comic_comment_send_model.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/views/community/comics/comment/commic_comment_item.dart';

class CommentList extends StatefulWidget {
  const CommentList({
    super.key,
    required this.dynamicId,
    this.parentId,
    required this.reply,
  });

  final int dynamicId;
  final int? parentId;
  final Function reply;

  @override
  State<StatefulWidget> createState() => _CommentList();
}

class _CommentList extends State<CommentList> {
  final _pageSize = 40;
  final PagingController<int, CommicCommentDynamicModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<CommicCommentDynamicModel>? result = await Api.getComicCommentList(
      dynamicId: widget.dynamicId,
      parentId: widget.parentId ?? 0,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;


    final ad = AdUtils().getAdInfo(AdApiType.COMMENT_TEXT);
    if (ad != null) {
      var comment = CommicCommentDynamicModel.fromJson({});
      comment.adComment = true;
      comment.logo = ad.adImage;
      comment.nickName = ad.adName;
      comment.content = ad.adDescription;
      // comment.createdAt = ad.createdAt;
      comment.jumpUrl = ad.adJump;
      comment.adId = ad.adId;
      result.insert(0, comment);
    }

    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PagedSliverList(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<CommicCommentDynamicModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, value, index) {
          return CommentItem(
            comment: value,
            dynamicId: widget.dynamicId,
            reply: (ComicCommentSendModel v, String nick) {
              widget.reply(v, nick);
            },
          ).marginOnly(bottom: 10.w);
        }));
  }
}
