import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/rich_text_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../../http/service/api_service.dart';
import '../../../../../model/comment/comment_model.dart';
import 'comment_enum.dart';

class CommentListSecondaryView extends StatefulWidget {
  final int id;
  final CommentModel model;
  final CommentType commentType; // 评论类型
  final Function(int, int, String) replySecondaryCallback;

  const CommentListSecondaryView({
    super.key,
    required this.id,
    required this.model,
    required this.commentType,
    required this.replySecondaryCallback,
  });

  @override
  State<CommentListSecondaryView> createState() =>
      _CommentListSecondaryViewState();
}

class _CommentListSecondaryViewState extends State<CommentListSecondaryView> {
  RxList<CommentModel> comments = <CommentModel>[].obs;
  int pageIndex = 1;
  var isShowAll = false.obs; // 是否显示全部评论

  /// 获取评论
  getComment({required bool isRefresh}) async {
    if (widget.model.adComment) return;

    if (isRefresh) {
      pageIndex = 1;
      comments.clear();
    }
    var url = '';

    if (widget.commentType == CommentType.comsic) {
    } else if (widget.commentType == CommentType.novel) {
      url = 'fiction/commentList';
    }
    Map<String, dynamic> queryMap = {
      if (widget.commentType == CommentType.comsic) 'comicsId': widget.id,
      if (widget.commentType == CommentType.novel) 'fictionId': widget.id,
      'parentId': widget.model.commentId,
      'page': pageIndex,
      'pageSize': 100,
    };
    try {
      final response = await httpInstance.get(
        url: url,
        queryMap: queryMap,
        complete: CommentModel.fromJson,
      );
      if (response.isNotEmpty) {
        comments.addAll(response);
        pageIndex++;
      }
    } catch (e) {
      comments.addAll([]);
    }
  }

  @override
  void initState() {
    getComment(isRefresh: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (comments.isEmpty) {
        return const SizedBox.shrink();
      }
      return Column(
        children: [
          5.verticalSpace,
          AppBgView(
            radius: 5.w,
            backgroundColor: COLOR.color_f3f5f8,
            padding: EdgeInsets.all(10.w),
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: comments.length <= 2
                          ? comments.length
                          : isShowAll.value
                              ? comments.length
                              : 1,
                      itemBuilder: (context, index) =>
                          _buildItemView(comments[index]),
                      separatorBuilder: (context, index) => 5.verticalSpace,
                    ),
                    _buildExpandAndCloseView(),
                  ],
                )),
          ),
        ],
      );
    });
  }

  _buildItemView(CommentModel item) {
    // 构建昵称和回复信息
    String prefix = "${item.nickName}：";
    List<String> specify = ["${item.nickName}："];
    if (item.beUserId != widget.model.userId) {
      prefix = "${item.nickName} 回复 ${item.beUserName}：";
      specify = [item.nickName, "${item.beUserName}："];
    }
    String content = "$prefix${item.content}";
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichTextView(
          text: content,
          specifyTexts: specify,
          style: TextStyle(color: COLOR.black, fontSize: 12.w),
          highlightStyle: const TextStyle(color: COLOR.color_66aee3),
          onTap: (value) {
            if (value == item.nickName) {
              Get.toBloggerDetail(userId: item.userId);
            } else {
              Get.toBloggerDetail(userId: item.beUserId);
            }
          },
        ).onOpaqueTap(() {
          widget.replySecondaryCallback
              .call(item.parentId, item.topId, item.nickName);
        }),
        if (item.img.isNotEmpty) ...[
          5.verticalSpace,
          ImageView(
            src: item.img,
            height: 85.w,
            fit: BoxFit.cover,
          ).onOpaqueTap(() {
            var pictures = <String>[];
            pictures.add(item.img);
            Get.toImageViewer(pictures);
          }),
        ],
      ],
    );
  }

  ///展开和收起
  _buildExpandAndCloseView() {
    return Column(
      children: [
        if (comments.isNotEmpty && comments.length > 2 && !isShowAll.value) ...[
          5.verticalSpace,
          Row(
            children: [
              TextView(
                text: '查看${comments.length - 1}条评论',
                color: COLOR.color_66aee3,
                fontSize: 12.w,
              ),
              5.horizontalSpace,
              Icon(
                Icons.arrow_forward_ios,
                color: COLOR.color_66aee3,
                size: 10.w,
              ),
            ],
          ).onOpaqueTap(() {
            isShowAll.value = true;
          }),
        ] else if (comments.isNotEmpty &&
            isShowAll.value &&
            comments.length > 2) ...[
          5.verticalSpace,
          TextView(
            text: '收起评论',
            color: COLOR.color_66aee3,
            fontSize: 12.w,
          ).onOpaqueTap(() {
            isShowAll.value = false;
          }),
        ],
      ],
    );
  }
}
