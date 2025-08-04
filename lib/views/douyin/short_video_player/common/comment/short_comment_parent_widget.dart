import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/base_refresh/simple_data_keeper.dart';
import '../../../../../components/circle_image.dart';
import '../../../../../components/easy_toast.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/utils.dart';
import '../../../../player/views/av_player_loading.dart';
import 'short_comment_input_dialog.dart';

class ShortCommentParentWidget extends StatefulWidget {
  final CommentModel model;
  const ShortCommentParentWidget(this.model, {super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortCommentParentWidget> {
  static const pageSize = 100;
  bool _isLoading = false;
  final _dataKeeper = SimpleDataKeeper<CommentModel>(false);

  CommentModel get model => widget.model;

  void _onSendSuccess(CommentModel fake) {
    setState(() {
      _dataKeeper.addData([fake]);
    });
  }

  Future<void> _loadMoreChild() async {
    setState(() => _isLoading = true);
    // final resp = await Api.getVideoComment(
    //   videoId: model.videoId,
    //   parentId: model.commentId,
    //   page: _dataKeeper.page,
    //   pageSize: pageSize,
    // );
    // setState(
    //   () {
    //     _isLoading = false;
    //     if (resp != null) {
    //       _dataKeeper.onLoadSuccess(resp, noMore: resp.length < pageSize);
    //     }
    //   },
    // );
  }

  Widget _buildHeader() => Row(
        children: [
          CircleImage.network(
            model.logo,
            size: 34.w,
            // onTap: () => Get.toUserPage(userId: model.userId),
          ),
          8.horizontalSpace,
          Expanded(
            child: Text(
              model.nickName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: COLOR.color_333333,
                fontSize: 14.w,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );

  Widget _buildContent() => Text(
        model.content,
        style: TextStyle(
          color: COLOR.color_666666,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildReply() => Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: COLOR.color_EEEEEE,
              borderRadius: Styles.borderRadius.all(13.5.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            height: 26.w,
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  model.replyNum > 0
                      ? '${Utils.numFmt(model.replyNum)}回复'
                      : '回复',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 12.w,
                  ),
                ),
                // 3.horizontalSpace,
                // Image.asset(
                //   AppImagePath.short_arrow_right,
                //   width: 12.w,
                //   height: 12.w,
                // ),
              ],
            ),
          ),
          15.horizontalSpace,
          Text(
            Utils.dateAgo(model.createdAt),
            style: TextStyle(color: COLOR.color_999999, fontSize: 12.w),
          )
        ],
      ).onTap(() async {
        if (model.isFake) {
          EasyToast.show('该评论正在审核中..');
          return;
        }
        final fake = await ShortCommentInputDialog.replyParent(
          videoId: model.videoId,
          parent: model,
        ).show();
        if (fake == null) return;
        _onSendSuccess(fake);
      });

  Widget _buildChildCommentHeader(CommentModel childComment) => Row(
        children: [
          CircleImage.network(childComment.logo, size: 24.w),
          10.horizontalSpace,
          Text(
            childComment.nickName,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ).onTap(() {
        // Get.toUserPage(userId: childComment.userId);
      });

  Widget _buildChildCommentContent(CommentModel childComment) {
    final textStyle = TextStyle(color: COLOR.color_666666, fontSize: 14.w);
    if (childComment.beUserId == model.userId) {
      // 回复主评论
      return Text(childComment.content, style: textStyle);
    } else {
      // 回复子评论
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('回复', style: textStyle),
          3.horizontalSpace,
          Text(
            '${childComment.beUserName}：',
            style: textStyle.copyWith(
              color: COLOR.color_333333,
              fontWeight: FontWeight.w600,
            ),
          ).onTap(() {
            // Get.toUserPage(userId: childComment.beUserId);
          }),
          Text(childComment.content, style: textStyle),
        ],
      );
    }
  }

  Widget _buildChildComment(CommentModel childComment) => Material(
        color: COLOR.color_EEEEEE,
        child: InkWell(
          onTap: () async {
            if (model.isFake || childComment.isFake) {
              EasyToast.show('该评论正在审核中..');
              return;
            }
            final fake = await ShortCommentInputDialog.replyChild(
              videoId: model.videoId,
              parent: model,
              child: childComment,
            ).show();
            if (fake == null) return;
            _onSendSuccess(fake);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildChildCommentHeader(childComment),
                _buildChildCommentContent(childComment).marginOnly(left: 34.w),
              ],
            ),
          ),
        ),
      );

  Widget _buildChildrenComments() {
    if (model.replyNum <= 0) return const SizedBox.shrink();
    if (_dataKeeper.dataInited && _dataKeeper.data.isEmpty) {
      return const SizedBox.shrink();
    }
    Widget? childCommentWidget;
    if (_dataKeeper.dataInited) {
      if (_dataKeeper.data.isEmpty) return const SizedBox.shrink();
      childCommentWidget = Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: COLOR.color_EEEEEE,
          borderRadius: Styles.borderRadius.all(6.w),
        ),
        child: Column(
          children: _dataKeeper.data.map((e) => _buildChildComment(e)).toList(),
        ),
      );
    }
    return Column(
      children: [
        10.verticalSpaceFromWidth,
        if (childCommentWidget != null) childCommentWidget,
        _buildExpand(),
      ],
    );
  }

  Widget _buildExpand() {
    if (_isLoading) return AvPlayerLoading(width: 30.w, height: 30.w);
    if (model.replyNum == 0) return const SizedBox.shrink();
    if (_dataKeeper.hasMore) {
      final remain = model.replyNum - _dataKeeper.data.length;
      String text = '';
      if (remain <= 0) {
        text = '展开更多回复';
      } else {
        text = '展开$remain条回复';
      }
      return Row(
        children: [
          Text(
            text,
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 13.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          // Image.asset(
          //   AppImagePath.short_expand_comment,
          //   width: 16.w,
          //   height: 16.w,
          // )
        ],
      ).onOpaqueTap(_loadMoreChild);
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: COLOR.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: COLOR.white,
            child: InkWell(
              onTap: () async {
                if (model.isFake) {
                  EasyToast.show('该评论正在审核中..');
                  return;
                }
                final fake = await ShortCommentInputDialog.replyParent(
                  videoId: model.videoId,
                  parent: model,
                ).show();
                if (fake == null) return;
                _onSendSuccess(fake);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.verticalSpaceFromWidth,
                  _buildHeader(),
                  4.verticalSpace,
                  _buildContent().marginLeft(44.w),
                  8.verticalSpace,
                ],
              ).baseMarginHorizontal,
            ),
          ),
          _buildReply().baseMarginHorizontal.marginLeft(44.w),
          _buildChildrenComments().baseMarginHorizontal.marginLeft(44.w),
        ],
      ),
    );
  }
}
