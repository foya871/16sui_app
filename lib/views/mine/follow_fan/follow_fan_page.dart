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
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/mine/fans_follower_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

import 'follow_fan_page_controller.dart';

class FollowFanPage extends GetView<FollowFanPageController> {
  const FollowFanPage({super.key});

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
        builderDelegate: PagedChildBuilderDelegate<FansFollowerModel>(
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

  _buildItemView(FansFollowerModel item) {
    var isAttention =
        (controller.title.value == "关注" ? true : item.attention ?? false).obs;
    return Row(
      children: [
        ImageView(
          src: item.logo ?? "",
          width: 50.w,
          height: 50.w,
          borderRadius: BorderRadius.circular(25.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ).onOpaqueTap(() {
          Get.toBloggerDetail(userId: item.userId ?? 0);
        }),
        10.horizontalSpace,
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: item.nickName ?? "",
                color: COLOR.black,
                fontSize: 14.w,
              ),
              TextView(
                text: '${Utils.numFmt(item.bu ?? 0)}个粉丝',
                color: COLOR.color_8e8e93,
                fontSize: 12.w,
              ),
            ],
          ),
        ),
        10.horizontalSpace,
        AppBgView(
          width: 60.w,
          height: 25.w,
          radius: 12.5.w,
          backgroundColor: COLOR.themeSelectedColor,
          text: "私信TA",
          textColor: COLOR.white,
          textSize: 12.w,
          onTap: () => Get.toMessageDetail(conversationId: item.userId ?? 0),
        ),
        15.horizontalSpace,
        Obx(() => AppBgView(
              width: 60.w,
              height: 25.w,
              radius: 12.5.w,
              backgroundColor:
                  isAttention.value ? COLOR.themeSelectedColor : COLOR.white,
              border: Border.all(color: COLOR.themeSelectedColor, width: 1.w),
              text: isAttention.value ? "已关注" : "+ 关注",
              textColor:
                  isAttention.value ? COLOR.white : COLOR.themeSelectedColor,
              textSize: 12.w,
              onTap: () {
                Api.followOrUnfollow(
                  toUserId: item.userId ?? 0,
                  isAttention: isAttention.value,
                ).then((value) {
                  if (value) {
                    isAttention.value = !isAttention.value;
                  }
                });
              },
            )),
      ],
    ).onTap(() {});
  }
}
