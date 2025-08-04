import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/unbox/unbox_history_record_page.dart';
import 'package:years_old_16/views/unbox/unbox_page_controller.dart';

class UnboxPage extends GetView<UnboxPageController> {
  const UnboxPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
    leading: IconButton(
      icon: const Icon(
        Icons.arrow_back_ios,
        color: COLOR.black,
      ),
      onPressed: () => Get.back(),
    ),
        title: Text(
          '暗网查档',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 18.w,
          ),
        ),
        centerTitle: true,
        actions: [
          Text(
            '历史记录',
            style: TextStyle(
              color: COLOR.black,
              fontSize: 15.w,
            ),
          ).marginOnly(left: 15.w, right: 15.w).onOpaqueTap(() {
            Navigator.push(
              Get.context!,
              MaterialPageRoute(
                builder: (context) => const UnboxHistoryRecordPage(),
              ),
            );
          }),
        ],
      );

  _buildHead() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Container(
                width: double.infinity,
                height: 38.w,
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: Row(
                  children: <Widget>[
                    Text(
                      '当前剩余免费查询次数：',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      '${controller.user.archiveNum ?? 0}',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 15.w,
                      ),
                    ),
                  ],
                ).marginOnly(left: 10.w),
              ).marginOnly(right: 10.w),
            ),
            Container(
              width: 130.w,
              height: 38.w,
              decoration: BoxDecoration(
                color: COLOR.color_63d2ff,
                borderRadius: BorderRadius.circular(5.w),
              ),
              child: Center(
                child: Text(
                  '免费领取次数',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ).onOpaqueTap(() {
              Get.toVip();
            }),
          ],
        ),
        Text(
          '请选择你要查询的方向',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ).marginOnly(top: 15.w),
        Row(
          children: <Widget>[
            Expanded(
              child: Container(
                width: 152.w,
                height: 38.w,
                decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: Center(
                  child: Text(
                    '身份证查询',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                  ),
                ),
              ).onOpaqueTap(() {
                controller.defaultText.value = '请输入身份证号';
                searchDialog('identity');
              }),
            ),
            Expanded(
              child: Container(
                width: 152.w,
                height: 38.w,
                decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: Center(
                  child: Text(
                    '手机号查询',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                  ),
                ),
              ).marginOnly(left: 8.w).onOpaqueTap(() {
                controller.defaultText.value = '请输入手机号';
                searchDialog('phone');
              }),
            ),
          ],
        ).marginOnly(top: 5.w),
        Row(
          children: <Widget>[
            Expanded(
              child: Container(
                width: 152.w,
                height: 38.w,
                decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: Center(
                  child: Text(
                    'QQ号查询',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                  ),
                ),
              ).onOpaqueTap(() {
                controller.defaultText.value = '请输入QQ号';
                searchDialog('qq');
              }),
            ),
            Expanded(
              child: Container(
                width: 152.w,
                height: 38.w,
                decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                child: Center(
                  child: Text(
                    '微博账号查询',
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                  ),
                ),
              ).marginOnly(left: 8.w).onOpaqueTap(() {
                controller.defaultText.value = '请输入微博账号';
                searchDialog('weibo');
              }),
            ),
          ],
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 15.w, top: 5.w, right: 15.w).sliver;
  }

  _buildResult() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '查询结果',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ).marginOnly(top: 15.w, bottom: 5.w),
        SingleChildScrollView(
          child: Container(
            width: double.infinity,
            height: 380.w,
            decoration: BoxDecoration(
              color: COLOR.color_f3f5f8,
              borderRadius: BorderRadius.circular(5.w),
            ),
            child: Stack(
              children: <Widget>[
                Obx(() {
                  return controller.success.value != true
                      ? Positioned(
                          top: 85,
                          left: 0,
                          right: 0,
                          child: _buildDefault(),
                        )
                      : (controller.success.value == true &&
                              controller.archive.value.info!.isNotEmpty)
                          ? Positioned(
                              left: 15.w,
                              top: 15.w,
                              right: 15.w,
                              bottom: 15.w,
                              child: SingleChildScrollView(
                                child: Text(
                                  controller.archive.value.info ?? '',
                                  style: TextStyle(
                                    color: COLOR.color_333333,
                                    fontSize: 14.w,
                                  ),
                                ),
                              ),
                            )
                          : Positioned(
                              top: 85,
                              left: 0,
                              right: 0,
                              child: _buildEmpty(),
                            );
                }),
              ],
            ),
          ),
        ),
        Obx(() {
          return (controller.success.value == true &&
                  controller.archive.value.info!.isNotEmpty)
              ? Container(
                  width: double.infinity,
                  height: 37.w,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: COLOR.color_63d2ff,
                      width: 1.w,
                    ),
                    borderRadius: BorderRadius.circular(18.w),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          '复制文档',
                          style: TextStyle(
                            color: COLOR.color_63d2ff,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_unbox_copy,
                          width: 12.w,
                          height: 12.w,
                        ).marginOnly(left: 5.w),
                      ],
                    ).onOpaqueTap(() async {
                      await Clipboard.setData(ClipboardData(
                          text: controller.archive.value.info ?? ''));
                      EasyToast.show('复制成功');
                    }),
                  ),
                ).marginOnly(top: 15.w)
              : const SizedBox.shrink();
        }),
      ],
    ).marginOnly(left: 15.w, right: 15.w).sliver;
  }

  _buildDefault() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.community_unbox_search,
          width: 80.w,
          height: 74.w,
        ),
        Text(
          '未进行查询',
          style: TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 5.w),
      ],
    );
  }

  _buildEmpty() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.community_unbox_empty,
          width: 80.w,
          height: 74.w,
        ),
        Text(
          '本次未查询到相关信息，消耗',
          style: TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 5.w),
        Text(
          '金币/次数已返回',
          style: TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 14.w,
          ),
        ),
      ],
    );
  }

  _buildInput() {
    return Container(
      width: 245.w,
      height: 35.w,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: COLOR.color_f3f5f8,
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: TextField(
        focusNode: controller.focusNode,
        controller: controller.contentEditingController,
        maxLines: 1,
        textAlign: TextAlign.left,
        style: TextStyle(
          color: COLOR.black,
          fontSize: 13.w,
        ),
        decoration: InputDecoration(
            contentPadding:
                EdgeInsets.symmetric(vertical: 11.w, horizontal: 10.w),
            hintText: controller.defaultText.value,
            hintStyle: TextStyle(
              color: COLOR.color_9B9B9B,
              fontSize: 13.w,
            ),
            enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
            focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
      ),
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w);
  }

  Future searchDialog(String type) {
    controller.contentEditingController.text = '';
    return showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: SizedBox(
            height: 235.w,
            child: Column(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_close02,
                  width: 30.w,
                  height: 30.w,
                ).marginOnly(left: 235.w, bottom: 10.w).onOpaqueTap(() {
                  Navigator.pop(context);
                }),
                Container(
                  width: 275.w,
                  height: 195.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.w),
                  ),
                  child: Column(
                    children: <Widget>[
                      Text(
                        '请输入要查询的信息',
                        style: TextStyle(
                          color: COLOR.black,
                          fontSize: 18.w,
                          fontWeight: FontWeight.w600,
                        ),
                      ).marginOnly(top: 20.w),
                      _buildInput(),
                      Container(
                        width: 160.w,
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_63d2ff,
                          borderRadius: BorderRadius.circular(18.w),
                        ),
                        child: Center(
                          child: Text(
                            controller.user.archiveNum! > 0
                                ? '消耗一次查询次数'
                                : '10金币查询一次',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 15.w,
                            ),
                          ).onOpaqueTap(() async {
                            if (controller
                                .contentEditingController.text.isEmpty) {
                              EasyToast.show('请输入查询信息');
                              return;
                            }

                            Navigator.pop(context);
                            var code = await controller.userArchive(type);
                            if (code == 1019) {
                              chargeDialog();
                            }
                          }),
                        ),
                      ).marginOnly(top: 20.w),
                      Text(
                        controller.user.archiveNum! > 0
                            ? '剩余可查询次数: ${controller.user.archiveNum}'
                            : '剩余可用金币数量: ${controller.assets.gold}',
                        style: TextStyle(
                          color: COLOR.color_8e8e93,
                          fontSize: 13.w,
                        ),
                      ).marginOnly(top: 5.w),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future chargeDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 286.w,
            height: 180.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '购买失败',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                ).marginOnly(top: 35.w),
                Text(
                  '金币不足暂时无法购买',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 14.w,
                  ),
                ).marginOnly(top: 10.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: 200.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_63d2ff,
                          borderRadius: BorderRadius.circular(18.w),
                        ),
                        child: Center(
                          child: Text(
                            '取消',
                            style: TextStyle(
                              color: COLOR.color_8e8e93,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    Expanded(
                      child: Container(
                        width: 200.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_63d2ff,
                          borderRadius: BorderRadius.circular(18.w),
                        ),
                        child: Center(
                          child: Text(
                            '立即充值',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 15.w,
                            ),
                          ).onOpaqueTap(() async {
                            Navigator.pop(context);
                            Get.toWallet();
                          }),
                        ),
                      ).marginOnly(left: 15.w),
                    ),
                  ],
                ).marginOnly(left: 15, top: 30.w, right: 15.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: CustomScrollView(
        slivers: <Widget>[
          _buildHead(),
          _buildResult(),
        ],
      ),
    );
  }
}
