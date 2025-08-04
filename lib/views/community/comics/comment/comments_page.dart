
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_upload/image_comm.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comment/comic_comment_send_model.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comics/comment/comment_list.dart';
import 'package:years_old_16/views/community/widget/community_ad.dart';

import 'comments_page_controller.dart';


class CommentsPage extends GetView<CommentsPageController> {
  CommentsPage({
    Key? key,
    required this.dynamicId,
  }) : super(key: key) {
    Get.put(CommentsPageController(dynamicId));
  }
  final int dynamicId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: CommonAppbar(
      //   title: Text("评论"),
      //   backgroundColor: COLOR.color_13141F,
      //   leading: IconButton(
      //     icon: Icon(Icons.arrow_back, color: Colors.white),
      //     onPressed: () => Get.back(),
      //   ),
      // ),
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return Column(
      children: [
        TextView(text: "评论", color: COLOR.black, fontSize: 18.sp,).marginTop(15.w),
        Expanded(
          child: CustomScrollView(
            slivers: <Widget>[
              CommentList(
                dynamicId: controller.dynamicId,
                reply: (ComicCommentSendModel v, String nick) {
                  controller.defaultText.value = '回复@$nick';
                  controller.params.value = v;
                  controller.focusNode.requestFocus();
                },
              ),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
        ),
        _buildBottom(),
      ],
    );
  }

  _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(10.w),
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width - 22.w,
                      height: 35.w,
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.only(left: 5.w, right: 10.w),
                      decoration: BoxDecoration(
                        color: COLOR.color_f3f5f8,
                        borderRadius: BorderRadius.circular(18.w),
                      ),
                      child: Row(
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: ImageComm(
                                limit: 1,
                                success: (v) {
                                  if (v.isNotEmpty) {
                                    controller.image.value = v[0];
                                    controller.focusNode.requestFocus();
                                  }
                                }),
                          ),
                          Text(
                            '请输入…,',
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 13.w,
                            ),
                          ),
                        ],
                      ),
                    ).onOpaqueTap(() {
                      controller.focusNode.requestFocus();
                    }),
                    /*Obx(() {
                      return Column(
                        children: <Widget>[
                          Image.asset(
                            controller.community.value.isLike == true
                                ? AppImagePath.community_praise
                                : AppImagePath.community_praise_no,
                            width: 16.w,
                            height: 16.w,
                          ),
                          Text(
                            Utils.numFmtCh(
                                controller.community.value.fakeLikes ?? 0),
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 13.w,
                            ),
                          ),
                        ],
                      ).marginOnly(left: 15.w).onOpaqueTap(() {
                        controller.communityPraise(
                            controller.community.value.dynamicId ?? 0,
                            controller.community.value.isLike ?? false);
                      });
                    }),*/
                  ],
                ),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child:AppBgView(
                  width: MediaQuery.of(context).size.width - 22.w,
                  height: 100.w,
                  radius: 15.w,
                  backgroundColor: COLOR.color_f3f5f8,
                  child:  Row(
                    children: <Widget>[
                      Container(
                        width: MediaQuery.of(context).size.width - 22.w,
                        height: 100.w,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          color: COLOR.color_f3f5f8,//todo
                          borderRadius: BorderRadius.circular(15.w),
                        ),
                        child: Row(
                          children: <Widget>[
                            Stack(
                              children: <Widget>[
                                Container(
                                  width: MediaQuery.of(context).size.width - 57.w,
                                  height: 100.w,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: const BoxDecoration(
                                      color: COLOR.color_f3f5f8),
                                  child: ValueListenableBuilder(
                                    valueListenable: controller.defaultText,
                                    builder: (context, value, child) {
                                      return TextField(
                                        focusNode: controller.focusNode,
                                        maxLines: 5,
                                        style: TextStyle(
                                          color: COLOR.black,
                                          fontSize: 13.w,
                                        ),
                                        controller: controller.commTextController,
                                        onSubmitted: (value) {
                                          controller.handleComment();
                                        },
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.all(10.w),
                                          hintText: value,
                                          hintStyle: TextStyle(
                                            color: COLOR.color_8e8e93,
                                            fontSize: 13.w,
                                          ),
                                          enabledBorder:
                                          const UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color:
                                                Color.fromRGBO(0, 0, 0, 0)),
                                          ),
                                          focusedBorder:
                                          const UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color:
                                                Color.fromRGBO(0, 0, 0, 0)),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Obx(() {
                                  return controller.image.value.isNotEmpty
                                      ? Positioned(
                                    left: 10.w,
                                    bottom: 10.w,
                                    child: Stack(
                                      children: <Widget>[
                                        ImageView(
                                          src: controller.image.value,
                                          width: 50.w,
                                          height: 50.w,
                                          borderRadius:
                                          BorderRadius.circular(5.w),
                                        ),
                                        Positioned(
                                          top: 2.w,
                                          right: 2.w,
                                          child: Image.asset(
                                            AppImagePath
                                                .community_add_delete,
                                            width: 13.w,
                                            height: 13.w,
                                          ).onOpaqueTap(() {
                                            controller.image.value = '';
                                          }),
                                        ),
                                      ],
                                    ),
                                  )
                                      : const SizedBox.shrink();
                                }),
                              ],
                            ),
                            Image.asset(
                              AppImagePath.community_comment_send,
                              width: 16.w,
                              height: 16.w,
                            ).onOpaqueTap(() {
                              controller.handleComment();
                            }),
                          ],
                        ),
                      ),
                      /*Obx(() {
                      return Column(
                        children: <Widget>[
                          Image.asset(
                            controller.community.value.isLike == true
                                ? AppImagePath.community_praise
                                : AppImagePath.community_praise_no,
                            width: 16.w,
                            height: 16.w,
                          ),
                          Text(
                            Utils.numFmtCh(
                                controller.community.value.fakeLikes ?? 0),
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 13.w,
                            ),
                          ),
                        ],
                      ).marginOnly(left: 15.w).onOpaqueTap(() {
                        controller.communityPraise(
                            controller.community.value.dynamicId ?? 0,
                            controller.community.value.isLike ?? false);
                      });
                    }),*/
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }


  Widget _buildCommentItem({
    required String avatarSrc,
    required String username,
    required String time,
    required String content,
    List<CommentReply> replies = const [],
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ImageView(
                src: avatarSrc,
                width: 40.w,
                height: 40.w,
                // borderRadius: 20.w,
              ),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    username,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    time,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: COLOR.color_8e8e93,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 10.w),
          Text(
            content,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white,
            ),
          ),
          if (replies.isNotEmpty)
            Container(
              margin: EdgeInsets.only(top: 10.w),
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: COLOR.color_2D2D2D,
                borderRadius: BorderRadius.circular(10.w),
              ),
              child: Column(
                children: [
                  for (var reply in replies)
                    _buildReplyItem(reply),
                  if (replies.length > 1)
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "查看 ${replies.first.replyCount} 条回复 >",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: COLOR.color_8e8e93,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildReplyItem(CommentReply reply) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${reply.username}: ",
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Expanded(
          child: Text(
            reply.content,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInputBar() {
    return Container(
      height: 50.w,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      decoration: BoxDecoration(
        color: COLOR.color_2D2D2D,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "请输入...",
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: COLOR.color_8e8e93,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Icon(
            Icons.camera_alt,
            size: 20.w,
            color: COLOR.color_8e8e93,
          ),
          SizedBox(width: 10.w),
          Text(
            "9248",
            style: TextStyle(
              fontSize: 14.sp,
              color: COLOR.color_8e8e93,
            ),
          ),
        ],
      ),
    );
  }
}

class CommentReply {
  final String username;
  final String content;
  final int replyCount;

  CommentReply({
    required this.username,
    required this.content,
    this.replyCount = 0,
  });
}