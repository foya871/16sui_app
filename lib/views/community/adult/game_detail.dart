import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/app_utils.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/app_bar/common_appbar.dart';
import '../../../components/diolog/dialog.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/adult/gamedetailmodel.dart';
import '../../../services/user_service.dart';
import '../../../utils/color.dart';
import 'adult_game_cell.dart';
import 'game_detail_controller.dart';
import 'horizontal_imagelist.dart';

class GameDetailPage extends GetView<GameDetailController> {
  const GameDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(GameDetailController()); // 初始化 Controller
    return Scaffold(
        body: Stack(
      children: [
        Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    ImageView(
                      src: controller.detail.value.coverPicture ?? "",
                      height: 211.h,
                      width: 375.w,
                    ),
                    CommonAppbar(title: const Text("")),
                    controller.detail.value.isLock ?? false
                        ? Container()
                        : Positioned(
                            bottom: 5.w,
                            left: 5.w,
                            child: Container(
                                height: 20.w,
                                padding: EdgeInsets.symmetric(horizontal: 5.w),
                                clipBehavior: Clip.hardEdge,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.w),
                                    color: Colors.white.withOpacity(0.5)),
                                child: Row(
                                  children: [
                                    ImageView(
                                      src: AppImagePath.comics_gold_game,
                                      height: 15.w,
                                      width: 15.w,
                                    ),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    TextView(
                                      text:
                                          "${controller.detail.value.priceGold}",
                                      color: Colors.black,
                                      fontSize: 12.w,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                )),
                          ),
                    Positioned(
                      right: 5.w,
                      bottom: 5.w,
                      child: Container(
                          height: 20.w,
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5.w),
                              color: const Color(0xff111316)),
                          child: Row(
                            children: [
                              TextView(
                                text: getHostTypeString(
                                    controller.detail.value.hostType),
                                color: Colors.white,
                                fontSize: 12.w,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          )),
                    ),
                  ],
                ),
                Expanded(
                  // 使用 Expanded 确保底部 Container 占用剩余空间，避免布局溢出
                  child: SingleChildScrollView(
                    // 如果内容可能超出屏幕，可以使用 SingleChildScrollView
                    child: Container(
                      margin: EdgeInsets.all(10.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // 内部 Column 同样左对齐
                        children: [
                          TextView(
                              text: controller.detail.value.gameName ?? "",
                              color: COLOR.black,
                              fontSize: 14.w),
                          SizedBox(
                            height: 15.w,
                          ),
                          Row(
                            // 包含 HorizontalImageList 的 Row
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: COLOR.color_63d2ff,
                                  borderRadius: BorderRadius.circular(5.w),
                                ),
                                height: 15.w,
                                width: 3.w,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              TextView(
                                  text: "游戏预览",
                                  color: COLOR.black,
                                  fontSize: 16.w),
                              // 关键：将 HorizontalImageList 包裹在 Expanded 中
                            ],
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          SizedBox(
                            height: 90.h,
                            child: HorizontalImageList(
                              imageUrls:
                                  controller.detail.value.publicityList ?? [],
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Row(
                            // 包含 HorizontalImageList 的 Row
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: COLOR.color_63d2ff,
                                  borderRadius: BorderRadius.circular(5.w),
                                ),
                                height: 15.w,
                                width: 3.w,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              TextView(
                                  text: "游戏简介",
                                  color: COLOR.black,
                                  fontSize: 16.w),
                              // 关键：将 HorizontalImageList 包裹在 Expanded 中
                            ],
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          TextView(
                              text: controller.detail.value.gameIntroduction ??
                                  "",
                              color: COLOR.black,
                              fontSize: 14.w),
                        ],
                      ),
                    ),
                  ),
                ),
                10.verticalSpace
              ],
            )),
        Obx(
          () => Positioned(
            left: 0,
            bottom: kIsWeb ? 15.w : 0,
            right: 0,
            child: SafeArea(
              child: controller.detail.value.isLock ?? false
                  ? buildBottomLinkViewPC(controller.detail.value)
                  : Container(
                      width: double.infinity,
                      height: 43.w,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImagePath.comics_lock_btn_bg),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: TextView(
                              textAlign: TextAlign.center,
                              text: '${controller.disPrice}金币 解锁',
                              fontSize: 15.w,
                              color: COLOR.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (!controller.hasDisCount.value)
                            Positioned(
                              top: 0,
                              right: 15.w,
                              child: ImageView(
                                src: AppImagePath.comics_game_bug_tips,
                                height: 14.w,
                              ),
                            ),
                          if (controller.hasDisCount.value)
                            Positioned(
                              top: 0,
                              right: 15.w,
                              child: Container(
                                width: 87.w,
                                height: 14.w,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        AppImagePath.app_default_discount_bg),
                                  ),
                                ),
                                child: TextView(
                                  text: '享${controller.discount * 10.0}折优惠',
                                  fontSize: 9.w,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ).onTap(() => controller.unLockGame()),
            ),
          ),
        ),
        Positioned(
          right: 10.w,
          bottom: 73.h,
          child: buildCollect(),
        )
      ],
    ));
  }

  void _tapCV(Gamedetailmodel detail) {
    var url = detail.downUrl ?? '';
    if (url.isEmpty) url = detail.pcDownUrl ?? '';
    if (url.isEmpty) {
      showToast("暂无下载链接");
      return;
    }
    AppUtils.copyToClipboard(url);
  }

  Widget buildBottomLinkViewPC(Gamedetailmodel value) {
    return Center(
      child: Container(
        height: 43.w,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(
              AppImagePath.comics_lock_btn_bg,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextView(
              text: "复制游戏下载链接",
              color: COLOR.color_FF5701,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(width: 5),
            ImageView(
              height: 12.h,
              src: AppImagePath.comics_copy_link_tips,
            ),
          ],
        ).onTap(() => _tapCV(value)),
      ).marginHorizontal(10.w),
    );
  }

  Widget buildCollect() {
    return GestureDetector(
        onTap: controller.toggleCollect, // 点击时切换状态
        child: Obx(
          () => Container(
            width: 45.0, // 按钮宽度
            height: 45.0, // 按钮高度
            decoration: BoxDecoration(
              color: controller.isCollected.value
                  ? Colors.grey.shade800
                  : Colors.grey.shade800, // 根据状态改变颜色
              shape: BoxShape.circle, // 圆形
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  controller.isCollected.value ? Icons.star : Icons.star_border,
                  // 根据状态改变图标
                  color: controller.isCollected.value
                      ? Colors.yellow
                      : Colors.white,
                  size: 20.0,
                ),
                Text(
                  controller.isCollected.value ? '已收藏' : '收藏',
                  // 根据状态改变文本
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.0,
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
