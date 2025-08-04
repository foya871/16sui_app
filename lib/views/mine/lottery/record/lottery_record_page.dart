import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../../../model/mine/reward_detail_model.dart';
import '../../../../routes/routes.dart';
import 'lottery_record_page_controller.dart';

class LotteryRecordPage extends GetView<LotteryRecordPageController> {
  const LotteryRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('奖励记录')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildInfoView(),
        15.verticalSpace,
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: [
              _buildContentView(0).keepAlive,
              _buildContentView(1).keepAlive,
              _buildContentView(2).keepAlive,
            ],
          ),
        ),
      ],
    ).marginAll(15.w);
  }

  _buildInfoView() {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.themeSelectedColor,
      padding: EdgeInsets.all(15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextView(
                text: "我的萝莉币",
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
              const Spacer(),
              Row(
                children: [
                  TextView(
                    text: "兑换VIP",
                    color: COLOR.white,
                    fontSize: 13.w,
                    fontWeight: FontWeight.w500,
                  ),
                  5.horizontalSpace,
                  Icon(
                    Icons.arrow_forward_ios,
                    color: COLOR.white,
                    size: 10.w,
                  ),
                ],
              ).onOpaqueTap(() {
                Get.toNamed(Routes.mineLotteryRedeemVip);
              })
            ],
          ),
          Obx(() => TextView(
                text:
                    "${controller.lotteryController.lotteryInfo.value.gold ?? 0}",
                color: COLOR.white,
                fontSize: 40.w,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    );
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 12.w);
    return Container(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs
            .map((e) => Tab(text: e.item1).paddingHorizontal(10.w))
            .toList(),
        isScrollable: true,
        indicatorColor: Colors.white,
        tabAlignment: TabAlignment.center,
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        labelStyle: style,
        unselectedLabelColor: COLOR.color_8e8e93,
        unselectedLabelStyle: style,
        indicator: BoxDecoration(
            color: COLOR.themeSelectedColor,
            borderRadius: BorderRadius.circular(25.w)),
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
        dividerHeight: 0,
      ),
    );
  }

  Widget _buildContentView(int tabIndex) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(tabIndex: tabIndex, isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(tabIndex: tabIndex, isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingController[tabIndex]!,
        padding: EdgeInsets.symmetric(vertical: 10.w),
        builderDelegate: PagedChildBuilderDelegate<RewardDetailModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value),
        ),
        separatorBuilder: (context, index) => 10.verticalSpace,
      ),
    );
  }

  _buildItemView(RewardDetailModel item) {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.all(15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: Utils.dateFmtWith(
              item.rewardTime ?? "",
              ['yyyy', '-', 'mm', '-', 'dd', ' ', 'HH', ':', 'nn'],
            ),
            fontSize: 10.w,
            color: COLOR.black,
          ),
          5.verticalSpace,
          Row(
            children: [
              TextView(
                text: item.rewardName ?? "",
                fontSize: 14.w,
                color: COLOR.black,
              ),
              const Spacer(),
              TextView(
                text: controller.getGiftToString(item.giftList ?? []),
                fontSize: 13.w,
                color: COLOR.black,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
