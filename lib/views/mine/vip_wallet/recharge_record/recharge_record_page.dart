import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/mine/record_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/utils.dart';

import 'recharge_record_page_controller.dart';

class RechargeRecordPage extends GetView<RechargeRecordPageController> {
  const RechargeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: Obx(() => Text(controller.title.value))),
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
        builderDelegate: PagedChildBuilderDelegate<RecordModel>(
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

  _buildItemView(RecordModel item) {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.all(15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextView(
                text: '订单号：${item.tradeNo}',
                fontSize: 10.w,
                color: COLOR.black,
              ),
              const Spacer(),
              TextView(
                text: item.status == 0 ? '成功' : '失败',
                fontSize: 12.w,
                color: COLOR.black,
              ),
            ],
          ),
          10.verticalSpace,
          Row(
            children: [
              ImageView(
                src: AppImagePath.app_default_pay_ali,
                width: 35.w,
                height: 35.w,
              ),
              10.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: item.title ?? "",
                      fontSize: 14.w,
                      color: COLOR.black,
                    ),
                    5.verticalSpace,
                    Row(
                      children: [
                        TextView(
                          text: Utils.dateFmtWith(
                            item.createdAt ?? "",
                            [
                              'yyyy',
                              '-',
                              'mm',
                              '-',
                              'dd',
                              ' ',
                              'HH',
                              ':',
                              'nn'
                            ],
                          ),
                          fontSize: 10.w,
                          color: COLOR.black,
                        ),
                        const Spacer(),
                        TextView(
                          text: "实付款:",
                          fontSize: 10.w,
                          color: COLOR.color_AEAFB5,
                        ),
                        5.horizontalSpace,
                        TextView(
                          text: "¥${item.amount}",
                          fontSize: 15.w,
                          color: COLOR.black,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
