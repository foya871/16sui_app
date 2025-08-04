import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'message_setting_controller.dart';

class MessageSettingPage extends GetView<MessageSettingController> {
  const MessageSettingPage({super.key});

  @override
  Widget build(BuildContext context) {

    List<String> topOperateList = ["清空消息","删除消息"];

    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text("聊天资料")),
      body: Padding(
        padding: EdgeInsets.only(top: 5.w, left: 15.w, right: 15.w),
        child: Column(
          children: [
            ...List.generate(topOperateList.length, (index) {
              return Container(
                height: 38.w,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(5.w),
                  border: Border.all(color: COLOR.color_63d2ff),
                ),
                alignment: Alignment.center,
                child: Text(topOperateList[index], style: TextStyle(color: COLOR.color_63d2ff, fontSize: 14.w),),
              ).marginBottom(10.w).onOpaqueTap(() {
                controller.clearMessage(clearConversation: index == 1);
              });
            }),
            _focusButton(),
          ],
        ),
      ),
    );
  }

  Widget _focusButton() {
    return Obx(() {
      return Container(
        height: 38.w,
        decoration: BoxDecoration(
          color: controller.focusValue.value ? COLOR.color_63d2ff : Colors.transparent,
          borderRadius: BorderRadius.circular(5.w),
          border: Border.all(color: COLOR.color_63d2ff),
        ),
        alignment: Alignment.center,
        child: Text(controller.focusValue.value ? "取消关注" : "关注", style: TextStyle(color: controller.focusValue.value ? COLOR.white : COLOR.color_63d2ff, fontSize: 14.w),),
      ).marginBottom(10.w).onOpaqueTap(() {
        controller.focusAction();
      });
    });
  }
}