import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/generate/app_image_path.dart';

import '../../../components/app_bg_view.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data_sliver_list.dart';
import '../../../components/text_view.dart';
import '../../../model/application/application_partner_child_model.dart';
import '../../../model/notice/notice_model.dart';
import '../../../utils/color.dart';
import 'notice_controller.dart';

class NoticePage extends GetView<NoticeController> {
  const NoticePage({super.key});

  @override
  Widget build(BuildContext context) {
    //分页
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('公告')),
      body: BaseRefreshSimpleWidget(
        controller,
        child: CustomScrollView(
          slivers: [_buildBody()],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(
      () {
        final data = controller.data;
        return NoDataSliverList.builder(
          itemCount: data.length,
          itemBuilder: (context, index) => _buildItemView(data[index]),
          noData: controller.dataInited,
        );
      },
    );
  }

  _buildItemView(NoticeModel item) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.w),
      width: 1.sw,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 5.w),
            child: ImageView(
              src: item.producerLogo??"",
              width: 35.w,
              height: 35.w,
              defaultPlace: AppImagePath.mine_notice_icon_notice_title,
            ),
          ),
          5.horizontalSpace,
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(5.w)),
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: item.title ?? "",
                    color: Colors.black,
                    fontSize: 14.w,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  TextView(
                    text: item.content ?? "",
                    color: Colors.black,
                    fontSize: 14.w,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
