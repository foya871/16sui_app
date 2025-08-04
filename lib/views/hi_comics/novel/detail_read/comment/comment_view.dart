import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/comment/comment_input_view.dart';

import '../../../../../components/ad/ad_enum.dart';
import '../../../../../components/ad/ad_utils.dart';
import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../../../../http/service/api_service.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import 'comment_enum.dart';
import 'comment_item_view.dart';

class CommentView extends StatefulWidget {
  final int id; // 需要获取评论的 ID
  final CommentType commentType; // 评论类型
  final int commentsCount; // 评论数量

  const CommentView({
    super.key,
    required this.id,
    required this.commentType,
    this.commentsCount = 0,
  });

  @override
  State<CommentView> createState() => _CommentViewState();
}

class _CommentViewState extends State<CommentView> {
  TextEditingController inputController = TextEditingController();
  final PagingController<int, CommentModel> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  var parentId = 0.obs; // 父评论 ID, 默认为 0
  var topId = 0.obs; // 顶部评论 ID, 默认为 0
  var hint = '请输入...'.obs;

  /// 获取评论
  getComment({required bool isRefresh}) async {
    if (isRefresh) {
      pageIndex = 1;
      pagingControllers.refresh();
    }
    var url = '';

    if (widget.commentType == CommentType.comsic) {
    } else if (widget.commentType == CommentType.novel) {
      url = 'fiction/commentList';
    }
    Map<String, dynamic> queryMap = {
      if (widget.commentType == CommentType.comsic) 'comicsId': widget.id,
      if (widget.commentType == CommentType.novel) 'fictionId': widget.id,
      'page': pageIndex,
      'pageSize': 20,
    };
    try {
      final response = await httpInstance.get(
        url: url,
        queryMap: queryMap,
        complete: CommentModel.fromJson,
      );
      List<CommentModel> list = [];
      if (isRefresh) {
        final ad = AdUtils().getAdInfo(AdApiType.COMMENT_TEXT);
        if (ad != null) {
          var comment = CommentModel.fromJson({});
          comment.adComment = true;
          comment.logo = ad.adImage ?? "";
          comment.nickName = ad.adName ?? "";
          comment.content = ad.adDescription ?? "";
          comment.createdAt = "";
          comment.jumpUrl = ad.adJump ?? "";
          comment.adId = ad.adId;
          list.add(comment);
        }
      }
      list.addAll(response);
      if (response.isNotEmpty) {
        pagingControllers.appendPage(list, pageIndex);
        pageIndex++;
      } else {
        pagingControllers.appendLastPage(list);
      }
    } catch (e) {
      pagingControllers.appendLastPage([]);
      pagingControllers.error = e.toString();
    }
  }

  @override
  void initState() {
    getComment(isRefresh: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      height: Get.height * 0.7,
      backgroundColor: COLOR.color_F8F8F9,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.w),
        topRight: Radius.circular(10.w),
      ),
      child: Column(
        children: [
          15.verticalSpace,
          _buildTitleView(),
          15.verticalSpace,
          Expanded(child: _buildCommentsView()),
          15.verticalSpace,
          Obx(() => CommentInputView(
                id: widget.id,
                commentType: widget.commentType,
                parentId: parentId.value,
                topId: topId.value,
                hint: hint.value,
                onSuccess: () {
                  hint.value = '请输入...';
                },
              )),
          if (kIsWeb) 15.verticalSpace,
        ],
      ),
    );
  }

  _buildTitleView() {
    return Center(
      child: TextView(
        text: '评论(${widget.commentsCount})',
        color: COLOR.black,
        fontSize: 18.w,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  _buildCommentsView() {
    return EasyRefresh(
      child: PagedListView.separated(
        pagingController: pagingControllers,
        padding: EdgeInsets.all(15.w),
        builderDelegate: PagedChildBuilderDelegate<CommentModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => CommentItemView(
              id: widget.id,
              model: value,
              commentType: widget.commentType,
              replyCallback: () {
                parentId.value = value.commentId;
                topId.value = value.commentId;
                hint.value = '回复 @${value.nickName}'; // 设置输入提示
                inputController.clear(); // 清空输入框内容
                FocusScope.of(context).requestFocus(FocusNode()); // 取消焦点
              },
              replySecondaryCallback: (_parentId, _topId, _nickName) {
                parentId.value = _parentId;
                topId.value = _topId;
                hint.value = '回复 @$_nickName'; // 设置输入提示
              }),
        ),
        separatorBuilder: (context, index) => 20.verticalSpace,
      ),
    );
  }
}
