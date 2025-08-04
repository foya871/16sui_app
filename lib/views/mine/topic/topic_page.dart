import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

import 'topic_page_controller.dart';

class TopicPage extends GetView<TopicPageController> {
  const TopicPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('我的话题')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getTopicData(isRefresh: true);
      },
      onLoad: () async {
        controller.getTopicData(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
        builderDelegate: PagedChildBuilderDelegate<CommunityTopicModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value, index),
        ),
        separatorBuilder: (context, index) => 20.verticalSpace,
      ),
    );
  }

  _buildItemView(CommunityTopicModel item, int index) {
    return Slidable(
      key: ValueKey(index),
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        extentRatio: 0.20,
        children: [
          SlidableAction(
            onPressed: (context) {
              controller.exitTopic(topicId: item.id ?? "");
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: '删除',
          ),
        ],
      ),
      child: Row(
        children: [
          ImageView(
            src: item.logo ?? "",
            width: 50.w,
            height: 50.w,
            borderRadius: BorderRadius.circular(10.w),
            defaultPlace: AppImagePath.app_default_avatar,
          ),
          10.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: item.name ?? "",
                  color: COLOR.black,
                  fontSize: 14.w,
                ),
                Row(
                  children: [
                    TextView(
                      text: "${Utils.numFmt(item.postNum ?? 0)}帖子",
                      color: COLOR.color_8e8e93,
                      fontSize: 12.w,
                    ),
                    30.horizontalSpace,
                    TextView(
                      text: "${Utils.numFmt(item.watchNum ?? 0)}次浏览",
                      color: COLOR.color_8e8e93,
                      fontSize: 12.w,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ).onOpaqueTap(() => Get.toTopicDetail(topic: item.name ?? '')),
    );
  }
}
