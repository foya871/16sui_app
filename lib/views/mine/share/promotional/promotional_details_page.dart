import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../../../model/mine/promote_income_record_model.dart';
import '../../../../utils/color.dart';
import 'promotional_details_page_controller.dart';

class PromotionalDetailsPage extends GetView<PromotionalDetailsPageController> {
  const PromotionalDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text("推广明细")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
        builderDelegate: PagedChildBuilderDelegate<PromoteIncomeRecordModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value),
        ),
        separatorBuilder: (context, index) => 20.verticalSpace,
      ),
    );
  }

  _buildItemView(PromoteIncomeRecordModel item) {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.all(15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: Utils.dateFmtWith(
              item.createdAt ?? "",
              ['yyyy', '-', 'mm', '-', 'dd', ' ', 'HH', ':', 'nn'],
            ),
            fontSize: 10.w,
            color: COLOR.color_8e8e93,
          ),
          10.verticalSpace,
          TextView(
            text: '推广用户',
            fontSize: 14.w,
            color: COLOR.black,
          ),
          Row(
            children: [
              TextView(
                text: '${item.ownerNickName}充值${item.rechargeMoney ?? 0}元',
                fontSize: 12.w,
                color: COLOR.color_8e8e93,
              ),
              const Spacer(),
              Row(
                children: [
                  TextView(
                    text: "获得:",
                    fontSize: 10.w,
                    color: COLOR.color_AEAFB5,
                  ),
                  5.horizontalSpace,
                  TextView(
                    text: "¥${item.amount ?? ''}",
                    fontSize: 15.w,
                    color: COLOR.black,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
