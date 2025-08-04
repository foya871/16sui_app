import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/components/upload/upload_enum.dart';
import 'package:years_old_16/components/upload/upload_image_video_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';

import 'feedback_page_controller.dart';

class FeedbackPage extends GetView<FeedbackPageController> {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text("常见问题与反馈")),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          TextView(
            text: '意见反馈',
            fontSize: 15.w,
            color: COLOR.black,
            fontWeight: FontWeight.w500,
          ),
          5.verticalSpace,
          _buildInputView(),
          15.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextView(
                text: '上传图片',
                fontSize: 15.w,
                color: COLOR.black,
                fontWeight: FontWeight.w500,
              ),
              TextView(
                text: '（最多上传6张，最大每张5M以内）',
                fontSize: 11.w,
                color: COLOR.color_7B808E,
              ),
            ],
          ),
          5.verticalSpace,
          UploadImageVideoView(
            width: 110.w,
            height: 110.w,
            defaultAddImage: AppImagePath.mine_upload_add,
            type: UploadType.image,
            maxLength: 6,
            onSuccessCallback: (type, images, videos) {
              if (images.isNotEmpty) {
                controller.images.clear();
                controller.images.addAll(images);
              }
            },
          ),
          15.verticalSpace,
          AppBgView(
            height: 40.w,
            radius: 20.w,
            backgroundColor: COLOR.themeSelectedColor,
            text: '提交',
            textSize: 15.w,
            textColor: COLOR.white,
            onTap: () => controller.submitFeedback(),
          ),
          20.verticalSpace,
          const ImageView(
            src: AppImagePath.mine_feedback_desc,
            width: double.infinity,
          ),
          20.verticalSpace,
        ],
      ),
    );
  }

  _buildInputView() {
    return AppBgView(
      radius: 5.w,
      padding: EdgeInsets.all(10.w),
      backgroundColor: COLOR.color_f3f5f8,
      child: TextField(
        controller: controller.textEditingController,
        maxLines: 7,
        style: TextStyle(
          fontSize: 13.w,
          color: COLOR.color_333333,
        ),
        decoration: InputDecoration(
          hintText: '请描述您在使用中遇到的问题',
          hintStyle: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_999999,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
