import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/components/ad_banner/insert_ad.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/notice_marquee_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../components/ad/ad_enum.dart';
import '../../components/ad_banner/ad_banner.dart';
import '../../components/image_view.dart';
import '../../utils/enum.dart';
import '../../utils/utils.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      body: Column(
        children: [
          SizedBox(
            child: VisibilityDetector(
              key: const ValueKey("mine_page"),
              onVisibilityChanged: (info) {
                if (info.visibleFraction == 1.0) {
                  controller.userService.updateAll();
                }
              },
              child: Container(height: 1.w, color: COLOR.transparent),
            ),
          ),
          Expanded(child: _bodyView()),
        ],
      ),
    );
  }

  _bodyView() {
    return CustomScrollView(
      slivers: [
        _buildHeadView().sliver,
        10.verticalSpace.sliver,
        _buildFunctionView1().sliver,
        10.verticalSpace.sliver,
        InsertAd(
          adress: AdApiType.INSERT_IMAGE,
          height: 100.w,
        ).marginHorizontal(15.w).sliver,
        10.verticalSpace.sliver,
        _buildFunctionView2().sliver,
        40.verticalSpace.sliver,
      ],
    );
  }

  ///头部信息
  Widget _buildHeadView() {
    return AppBgView(
      imagePath: AppImagePath.mine_head_bg,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: COLOR.transparent,
            shadowColor: COLOR.transparent,
            actions: [
              ImageView(
                src: AppImagePath.mine_icon_setting,
                width: 24.w,
                height: 24.w,
              ).onOpaqueTap(() => controller.onClick("设置")),
            ],
          ),

          ///用户信息
          _buildUserInfoView(),
          15.verticalSpace,
          AppBgView(
            backgroundColor: COLOR.color_e7f8ff,
            radius: 10.w,
            child: Column(
              children: [
                Obx(() => AppBgView(
                      height: 68.w,
                      radius: 10.w,
                      imagePath: AppImagePath.mine_head_vip_bg,
                      fit: BoxFit.fill,
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      onTap: () => controller.onClick("VIP"),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              const Spacer(),
                              TextView(
                                text: controller.userService.isVIP
                                    ? 'VIP到期时间：${Utils.dateFmt(controller.userService.user.expiredVip ?? "")}'
                                    : '开通会员 全场畅看',
                                fontSize: 14.w,
                                color: COLOR.color_111316,
                              ),
                              10.verticalSpace,
                            ],
                          ),
                          AppBgView(
                            width: 74.w,
                            height: 26.w,
                            radius: 13.w,
                            backgroundColor: COLOR.black,
                            text: controller.userService.isVIP ? '续费' : '开通会员',
                            textColor: COLOR.white,
                            textSize: 13.w,
                            onTap: () => controller.onClick("VIP"),
                          ),
                        ],
                      ),
                    )),
                NoticeMarqueeView(
                  backgroundColor: COLOR.color_e7f8ff,
                  isOtherAnn: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///用户信息
  _buildUserInfoView() {
    return Column(
      children: [
        ///头像、昵称、ID
        Row(
          children: [
            Obx(() => ImageView(
                  src: "${controller.userService.user.logo}",
                  width: 65.w,
                  height: 65.w,
                  borderRadius: BorderRadius.circular(33.w),
                  defaultPlace: AppImagePath.app_default_avatar,
                )),
            10.horizontalSpace,
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Obx(() => TextView(
                          text:
                              controller.userService.user.nickName ?? '游客0000',
                          fontSize: 20.w,
                          color: COLOR.black,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )),

                    ///VIP身份标识
                  ],
                ),
                3.verticalSpace,
                Obx(() => TextView(
                      text: "ID:${controller.userService.user.userId}",
                      fontSize: 12.w,
                      color: COLOR.color_8e8e93,
                    )),
                if ((controller.userService.user.cityName ?? '').isNotEmpty ||
                    (controller.userService.user.tags?.isNotEmpty ??
                        false)) ...[
                  3.verticalSpace,
                  Obx(() => Row(
                        children: [
                          TextView(
                            text: controller.userService.user.cityName ?? "",
                            color: COLOR.color_8e8e93,
                            fontSize: 11.w,
                          ),
                          10.horizontalSpace,
                          ...controller.userService.user.tags
                                  ?.asMap()
                                  .entries
                                  .map((e) => TextView(
                                        text: e.value.isNotEmpty
                                            ? "#${e.value}"
                                            : "",
                                        color: COLOR.color_8e8e93,
                                        fontSize: 11.w,
                                      ).marginRight(5.w))
                                  .toList() ??
                              [],
                        ],
                      )),
                ],
              ],
            )),
          ],
        ).onOpaqueTap(() => controller.onClick("编辑资料")),
        10.verticalSpace,

        ///发布、收藏、关注、粉丝、
        Obx(() => Row(
              children: [
                Expanded(
                  flex: 1,
                  child: _buildUserInfoItemView(
                      controller.userService.user.dynNum ?? 0, '发布'),
                ),
                Expanded(
                  flex: 1,
                  child: _buildUserInfoItemView(
                      controller.userService.user.favorites ?? 0, '收藏'),
                ),
                Expanded(
                  flex: 1,
                  child: _buildUserInfoItemView(
                      controller.userService.user.ua ?? 0, '关注'),
                ),
                Expanded(
                  flex: 1,
                  child: _buildUserInfoItemView(
                      controller.userService.user.bu ?? 0, '粉丝'),
                ),
              ],
            )),
      ],
    );
  }

  _buildUserInfoItemView(int count, String title) {
    return Column(
      children: [
        TextView(
          text: Utils.numFmt(count),
          color: COLOR.black,
          fontSize: 18.w,
          fontWeight: FontWeight.w600,
        ),
        TextView(
          text: title,
          color: COLOR.color_8e8e93,
          fontSize: 12.w,
        ),
      ],
    ).onOpaqueTap(() => controller.onClick(title));
  }

  ///消息中心、金币充值、AI脱衣、分享赚钱、福利抽奖
  Widget _buildFunctionView1() {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.w),
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5),
        itemCount: controller.list1.length,
        itemBuilder: (BuildContext context, int index) {
          return index == 0
              ? Obx(() => _buildFunctionItemView1(
                    controller.list1[index],
                    controller.noticeService.unreadTotal.value,
                  ))
              : _buildFunctionItemView1(controller.list1[index], 0);
        },
      ),
    );
  }

  _buildFunctionItemView1(Tuple2 item, int unReadCount) {
    return Column(
      children: [
        Badge(
          label: Center(
              child:
                  TextView(text: "${unReadCount > 99 ? '99+' : unReadCount}")),
          backgroundColor:
              unReadCount <= 0 ? COLOR.transparent : COLOR.color_FF4a78,
          textColor: unReadCount <= 0 ? COLOR.transparent : COLOR.white,
          child: ImageView(
            src: item.item1,
            width: 35.w,
            height: 35.w,
          ),
        ),
        5.verticalSpace,
        TextView(
          text: item.item2,
          fontSize: 13.w,
          color: COLOR.black,
        ),
      ],
    ).onOpaqueTap(() => controller.onClick(item.item2));
  }

  Widget _buildFunctionView2() {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: MasonryGridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 15.w),
        crossAxisCount: 4,
        itemCount: controller.list2.length,
        itemBuilder: (BuildContext context, int index) {
          return index == 2 || index == 3
              ? Obx(() => _buildFunctionItemView2(
                    controller.list2[index],
                    index == 2
                        ? controller.noticeService.commentNoticeNum.value
                        : controller.noticeService.praisedNoticeNum.value,
                  ))
              : _buildFunctionItemView2(
                  controller.list2[index],
                  0,
                );
        },
      ),
    );
  }

  _buildFunctionItemView2(Tuple2 item, int unReadCount) {
    return Column(
      children: [
        Badge(
          label: Center(
              child:
                  TextView(text: "${unReadCount > 99 ? '99+' : unReadCount}")),
          backgroundColor:
              unReadCount <= 0 ? COLOR.transparent : COLOR.color_FF4a78,
          textColor: unReadCount <= 0 ? COLOR.transparent : COLOR.white,
          child: ImageView(
            src: item.item1,
            width: 18.w,
            height: 18.w,
          ),
        ),
        5.verticalSpace,
        TextView(
          text: item.item2,
          fontSize: 13.w,
          color: COLOR.color_111316,
        ),
      ],
    ).onOpaqueTap(() => controller.onClick(item.item2)).paddingBottom(15.w);
  }
}
