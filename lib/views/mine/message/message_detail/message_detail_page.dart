import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/zim/im_enum.dart';
import 'package:years_old_16/zim/im_ext.dart';

import '../../../../components/image_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../zim/im_message_model.dart';
import 'message_detail_controller.dart';

class MessageDetailPage extends GetView<MessageDetailPageController> {
  const MessageDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("MessageDetailPage"),
      onVisibilityChanged: (VisibilityInfo info) {
        var isShow = info.visibleFraction * 100 == 100;
        if (isShow) {
          controller.onShow();
        }
      },
      child: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: COLOR.white,
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: COLOR.black,
              ),
              onPressed: () => Get.back(),
            ),
            title: Obx(() {
              return Text(controller.title.value);
            }),
            actions: [
              _focusButton(),
              _moreButton(),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Listener(
                        onPointerMove: (_) => FocusScope.of(context).unfocus(),
                        onPointerDown: (_) => FocusScope.of(context).unfocus(),
                        child: AnimatedList(
                          key: controller.listKey,
                          controller: controller.scrollController,
                          initialItemCount: controller.messageList.length,
                          itemBuilder: (context, index, animation) {
                            final currentMessage =
                                controller.messageList[index];
                            final previousMessage = index > 0
                                ? controller.messageList[index - 1]
                                : null;
                            final isBottom =
                                index == controller.messageList.length - 1;

                            final isShowTime = previousMessage == null ||
                                ((currentMessage.timestamp ?? 0) -
                                        (previousMessage.timestamp ?? 0)) >
                                    ImConst.INTERVAL_TIME;

                            return SlideTransition(
                              position: Tween<Offset>(
                                begin: Offset(
                                    currentMessage.isMe ? 1.0 : -1.0, 0.0),
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                  parent: animation, curve: Curves.easeOut)),
                              child: _buildItem(
                                  currentMessage, isBottom, isShowTime),
                            );
                          },
                        ),
                      ),
                      _openVipView(),
                    ],
                  ),
                ),
                KeyboardVisibilityBuilder(builder: (context, visible) {
                  if (visible) {
                    Future<void>.delayed(const Duration(milliseconds: 300),
                        () => controller.scrollToBottom());
                  }
                  return const SizedBox();
                }),
                _bottomView(context),
              ],
            ),
          )),
    );
  }

  Widget _bottomView(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.w),
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.w),
      decoration: BoxDecoration(
          color: COLOR.color_f3f5f8, borderRadius: BorderRadius.circular(18.w)),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: TextStyle(
                color: COLOR.black,
                fontSize: 13.w,
                fontWeight: FontWeight.normal,
              ),
              controller: controller.inputController,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              // 允许自动换行
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                hintText: controller.inputText,
                hintStyle: TextStyle(
                  color: COLOR.color_9B9B9B,
                  fontSize: 13.w,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus(); // 发送后收起键盘
              controller.sendMessage();
            },
            child: ImageView(
              src: AppImagePath.mine_im_icon_send_message,
              height: 18.w,
              width: 18.w,
            ),
          )
        ],
      ),
    );
  }

  Widget _focusButton() {
    return Obx(
      () => Offstage(
        offstage: !controller.showFocus,
        child: Container(
          width: 50.w,
          height: 23.w,
          decoration: BoxDecoration(
            color:
                controller.focusValue.value ? COLOR.color_63d2ff : COLOR.white,
            border: Border.all(color: COLOR.color_63d2ff),
            borderRadius: BorderRadius.circular(11.5.w),
          ),
          alignment: Alignment.center,
          child: Text(controller.focusValue.value ? "已关注" : "+ 关注",
              style: TextStyle(
                  color: controller.focusValue.value
                      ? COLOR.white
                      : COLOR.color_63d2ff,
                  fontSize: 11.w)),
        ).paddingRight(10.w).onOpaqueTap(controller.focusAction),
      ),
    );
  }

  Widget _moreButton() {
    return Offstage(
      offstage: !controller.showMore,
      child:
          const Icon(Icons.more_horiz_outlined, size: 22, color: Colors.black)
              .paddingRight(15.w)
              .onOpaqueTap(() {
        controller.moreAction();
      }),
    );
  }

  /// 增加时间显示
  Widget _buildItem(IMMessageModel msg, bool isBottom, bool isShowTime) {
    return Column(
      children: [
        if (isShowTime)
          Padding(
            padding: EdgeInsets.only(bottom: 10.w),
            child: Text(msg.showTime,
                style: TextStyle(fontSize: 13.w, color: COLOR.color_9f9f9f)),
          ),
        Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
            child: Row(
                mainAxisAlignment:
                    msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!msg.isMe)
                    ImageView(
                      src: controller.avatar.value,
                      height: 40.w,
                      width: 40.w,
                      borderRadius: BorderRadius.circular(20.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ).onOpaqueTap(()=>controller.toUserDetail()),
                  5.horizontalSpace,
                  Flexible(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 255.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 10.w),
                        decoration: BoxDecoration(
                          color: msg.isMe
                              ? COLOR.color_63d2ff
                              : COLOR.color_f3f5f8,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.w),
                            topRight: Radius.circular(10.w),
                            bottomLeft: Radius.circular(msg.isMe ? 10.w : 0.w),
                            bottomRight: Radius.circular(msg.isMe ? 0.w : 10.w),
                          ),
                        ),
                        child: Text(
                          msg.content ?? '',
                          style: TextStyle(
                            fontSize: 14.w,
                            fontWeight: FontWeight.normal,
                            color: msg.isMe ? COLOR.white : COLOR.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  5.horizontalSpace,
                  if (msg.isMe)
                    ImageView(
                      src: msg.avatar,
                      height: 40.w,
                      width: 40.w,
                      borderRadius: BorderRadius.circular(20.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ),
                ])),
        if (isBottom)
          SizedBox(
            height: 30.w,
          ),
      ],
    );
  }

  /// 开通会员
  Widget _openVipView() {
    return Positioned(
        left: 15.w,
        bottom: 0,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 7.w, horizontal: 13.w),
          decoration: BoxDecoration(
              color: COLOR.color_ffe763,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.w),
                topRight: Radius.circular(15.w),
                bottomLeft: Radius.zero,
                bottomRight: Radius.circular(15.w),
              )),
          child: Text(controller.openVipText,
              style: TextStyle(color: COLOR.black, fontSize: 12.w)),
        ).onOpaqueTap(controller.toVip));
  }
}
