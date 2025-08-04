import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comic_comment_dynamic_model.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comics/comment/commic_comment_dialog.dart';

class CommentItem extends StatefulWidget {
  const CommentItem({
    super.key,
    required this.comment,
    required this.dynamicId,
    required this.reply,
  });

  final CommicCommentDynamicModel comment;
  final int dynamicId;
  final Function reply;

  @override
  State createState() => _CommentItem();
}

class _CommentItem extends State<CommentItem> {
  var params = CommentSendModel.fromJson({});
  var model = CommicCommentDynamicModel.fromJson({});
  var total = 0;
  var show = false;

  Future _initListData(int parentId) async {
    List<CommicCommentDynamicModel>? result = await LoadingView.singleton.wrap(
      context: context,
      asyncFunction: () async {
        return await Api.getComicCommentList(
          dynamicId: widget.dynamicId,
          parentId: parentId,
          page: 1,
          pageSize: 10,
        );
      },
    );

    result ??= [];
    setState(() {
      if (result != null && result.isNotEmpty) {
        model = result[0];
        total = result.length;
        show = true;
        widget.comment.comments = result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var replyNum = widget.comment.replyNum ?? 0;
    if (widget.comment.comments != null &&
        widget.comment.comments!.isNotEmpty) {
      model = widget.comment.comments![0];
      total = widget.comment.comments!.length;
      show = true;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.comment.logo ?? '',
              size: 35.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.comment.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.color_9B9B9B,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                if (widget.comment.createdAt != null &&
                    widget.comment.createdAt!.isNotEmpty)
                  Text(
                    Utils.dateAgo(widget.comment.createdAt ?? ''),
                    style: TextStyle(
                      color: COLOR.color_030303, //todo
                      fontSize: 11.w,
                    ),
                  )
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (widget.comment.img != null && widget.comment.img != '')
              ImageView(
                src: widget.comment.img ?? '',
                width: 150.w,
                height: 85.w,
                borderRadius: BorderRadius.circular(5.w),
              ).marginOnly(bottom: 5.w).onOpaqueTap(() {
                var pictures = <String>[];
                pictures.add(widget.comment.img ?? '');
                Get.toImageViewer(pictures);
              }),
            Text(
              widget.comment.content ?? '',
              style: TextStyle(
                color: (widget.comment.officialComment == true ||
                        widget.comment.adComment == true)
                    ? COLOR.color_2853ff
                    : COLOR.black,
                fontSize: 12.w,
                height: 1.5,
              ),
            ),
            (widget.comment.officialComment == true ||
                    widget.comment.adComment == true)
                ? SizedBox.shrink()
                : Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.w),
                    child: Row(
                      children: <Widget>[
                        Text(
                          replyNum > 0 ? '查看 $replyNum 条回复' : '回复',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow,
                          width: 10.w,
                          height: 10.w,
                        ),
                      ],
                    ).onOpaqueTap(() {
                      if (replyNum > 0) {
                        if (!show) {
                          _initListData(widget.comment.commentId ?? 0);
                        }
                      } else {
                        params = CommentSendModel.fromJson({
                          'parentId': widget.comment.commentId,
                          'topId': widget.comment.commentId,
                        });
                        widget.reply(params, widget.comment.nickName ?? '');
                      }
                    }),
                  ),
            if (total > 0)
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        CircleImage.network(
                          model.logo ?? '',
                          size: 19.w,
                        ),
                        Text(
                          model.nickName ?? '',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ).marginOnly(left: 5.w),
                      ],
                    ),
                    if (model.img != null && model.img != '')
                      ImageView(
                        src: model.img ?? '',
                        width: 150.w,
                        height: 85.w,
                        borderRadius: BorderRadius.circular(5.w),
                      ).marginOnly(left: 24.w, top: 5.w).onOpaqueTap(() {
                        var pictures = <String>[];
                        pictures.add(model.img ?? '');
                        Get.toImageViewer(pictures);
                      }),
                    Text(
                      model.content ?? '',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 12.w,
                      ),
                    ).marginOnly(left: 24.w, top: 5.w),
                    Padding(
                      padding:
                          EdgeInsets.only(left: 24.w, top: 5.w, bottom: 10.w),
                      child: Row(
                        children: <Widget>[
                          Text(
                            '查看 $total 条回复',
                            style: TextStyle(
                              color: COLOR.color_66aee3, //todo
                              fontSize: 11.w,
                            ),
                          ),
                          Image.asset(
                            AppImagePath.community_arrow,
                            width: 10.w,
                            height: 10.w,
                          ),
                        ],
                      ).onOpaqueTap(() {
                        CommentDialog(
                          widget.dynamicId,
                          widget.comment.commentId ?? 0,
                          widget.comment.nickName ?? '',
                        ).show();
                      }),
                    ),
                  ],
                ).marginOnly(left: 10.w, top: 10.w, right: 10.w),
              ),
          ],
        ).marginOnly(top: 5.w, left: 40.w),
      ],
    ).onOpaqueTap(() {
      if (widget.comment.officialComment == true) {
        jumpExternalURL(widget.comment.jumpUrl ?? "");
      } else if (widget.comment.adComment == true) {
        jumpExternalURL(widget.comment.jumpUrl ?? "",
            adId: widget.comment.adId);
      }
    });
  }
}
