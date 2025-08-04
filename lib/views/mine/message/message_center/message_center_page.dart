import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/zim/im_conversation_model.dart';
import 'package:years_old_16/zim/im_ext.dart';
import 'package:years_old_16/zim/im_service.dart';

import '../../../../generate/app_image_path.dart';
import '../../../../utils/color.dart';
import '../../../../zim/im_message_model.dart';
import 'message_center_page_controller.dart';
import '../message_detail/message_detail_page.dart';

class MessageCenterPage extends GetView<MessageCenterPageController> {
  const MessageCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("MessageCenterPage"),
      onVisibilityChanged: (VisibilityInfo info) {
        var isShow = info.visibleFraction == 1;
        if (isShow) {
          controller.onShow();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.black,
            ),
            onPressed: () => Get.back(),
          ),
          title: _titleView(),
          actions: [
            Image.asset(AppImagePath.mine_im_icon_customer,
                    width: 22, height: 22)
                .paddingRight(15.w)
                .onOpaqueTap(controller.toCustomerAction),
          ],
        ),
        body: _buildBodyView(),
      ),
    );
  }

  _titleView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("消息中心", style: TextStyle(color: COLOR.black, fontSize: 18.w)),
        5.horizontalSpace,
        Image.asset(AppImagePath.mine_im_icon_message_clear,
            width: 13.w, height: 13.w),
      ],
    ).onOpaqueTap(controller.clearMessage);
  }

  _buildMockData() {
    return GestureDetector(
      onTap: () {
        Get.find<ImService>().sendMessage(to: 15, content: "测试消息");
      },
      child: Center(
          child: Text(
        '发送消息',
        style: TextStyle(fontSize: 14.w, color: COLOR.black),
      )),
    );
  }

  ///没有bug的情况下是不会有这个页面的，默认会获取到机器人会话
  _buildNoData() {
    return const NoData();
  }

  /// 顶部操作View
  _topOperateView() {
    List<String> titleList = ["公告", "我的互动", "获赞", "我的话题"];
    List<String> iconList = [
      AppImagePath.mine_im_icon_notification,
      AppImagePath.mine_im_icon_interaction,
      AppImagePath.mine_im_icon_like,
      AppImagePath.mine_im_icon_topic,
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.w),
      decoration: BoxDecoration(
        color: COLOR.color_f3f5f8,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(titleList.length, (index) {
            int value = 0;
            switch (index) {
              case 0:
                value = controller.noticeService.sysNoticeNum.value;
                break;
              case 1:
                value = controller.noticeService.commentNoticeNum.value;
                break;
              case 2:
                value = controller.noticeService.praisedNoticeNum.value;
                break;
            }
            return Column(
              children: [
                15.verticalSpace,
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset(iconList[index], width: 35.w, height: 35.w),
                    if (value > 0)
                      Positioned(
                          top: -9.w,
                          right: -9.w,
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            constraints: BoxConstraints(
                              minWidth: 18.w,
                            ),
                            decoration: BoxDecoration(
                              color: COLOR.color_FF4a78,
                              borderRadius: BorderRadius.circular(9.w),
                            ),
                            height: 18.w,
                            child: Text(
                              "$value",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 12.w),
                            ),
                          )),
                  ],
                ),
                5.verticalSpace,
                Text(titleList[index],
                    style:
                        TextStyle(color: COLOR.color_111316, fontSize: 14.w)),
                15.verticalSpace,
              ],
            ).onOpaqueTap(() {
              controller.operateAtIndex(index);
            });
          }),
        );
      }),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _topOperateView(),
        Expanded(
          child: Obx(() {
            final conversations = controller.conversationList;
            if (conversations.isEmpty) {
              return _buildNoData();
            }
            return ListView.builder(
              itemCount: conversations.length,
              itemBuilder: (context, index) {
                final msg = conversations[index];
                return _buildItem(msg, index);
              },
            );
          }),
        ),
      ],
    );
  }

  _buildItem(IMConversationModel conversation, int index) {
    return GestureDetector(
      onTap: () => controller.toDetail(conversation.conversationId ?? 0),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.w),
        child: Slidable(
          key: ValueKey(index),
          endActionPane: index != 0
              ? ActionPane(
                  motion: const DrawerMotion(),
                  extentRatio: 0.20,
                  children: [
                    CustomSlidableAction(
                      onPressed: (context) {
                        controller.deleteConversationAtIndex(index);
                      },
                      backgroundColor: COLOR.color_FF4a78,
                      foregroundColor: COLOR.white,
                      child: ImageView(
                        src: AppImagePath.mine_im_icon_delete,
                        width: 20.w,
                      ),
                    ),
                  ],
                )
              : null,
          child: Row(
            children: [
              ImageView(
                src: conversation.avatar ?? "",
                height: 40.w,
                width: 40.w,
                borderRadius: BorderRadius.circular(40.w),
                defaultPlace: AppImagePath.app_default_avatar,
              ),
              8.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conversation.title ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14.w, color: COLOR.black),
                    ),
                    Text(
                      conversation.lastMessage ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          TextStyle(fontSize: 12.sp, color: COLOR.color_8e8e93),
                    )
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    conversation.showTime,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(fontSize: 11.sp, color: COLOR.color_8e8e93),
                  ),
                  if ((conversation.unreadCount ?? 0) > 0)
                    Container(
                      constraints: BoxConstraints(
                        minWidth: 16.w,
                        minHeight: 16.w,
                      ),
                      decoration: BoxDecoration(
                          color: COLOR.color_FF4a78,
                          borderRadius: BorderRadius.circular(16.w)),
                      child: Center(
                        child: Text(
                          conversation.unreadCount.toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 11.sp, color: COLOR.white),
                        ),
                      ),
                    )
                ],
              ),
              8.horizontalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
