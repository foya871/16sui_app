import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_upload/image_upload.dart';
import 'package:years_old_16/components/video_upload/video_upload.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/release/community_release_page_controller.dart';
import 'package:years_old_16/views/community/topic/topic_select_page.dart';

class CommunityReleasePage extends GetView<CommunityReleasePageController> {
  const CommunityReleasePage({super.key});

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
          '发布动态',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.black,
            fontSize: 18.w,
          ),
        ),
        centerTitle: true,
        actions: [
          Image.asset(
            AppImagePath.community_release_btn,
            width: 50.w,
            height: 23.w,
          ).marginOnly(left: 15.w, right: 15.w).onOpaqueTap(() {
            controller.release();
          }),
        ],
      );

  _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '标题',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          width: double.infinity,
          height: 60.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            focusNode: controller.titleFocusNode,
            controller: controller.titleEditingController,
            maxLines: 2,
            maxLength: 30,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.black,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 8.w, horizontal: 8.w),
              hintText: '请输入帖子标题',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 14.w,
              ),
              border: InputBorder.none,
            ),
          ),
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w).sliver;
  }

  _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '内容',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          width: double.infinity,
          height: 120.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            focusNode: controller.contentFocusNode,
            controller: controller.contentEditingController,
            maxLines: 5,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.black,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 8.w, horizontal: 8.w),
              hintText: '请输入内容（选填）',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 14.w,
              ),
              border: InputBorder.none,
            ),
          ),
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w).sliver;
  }

  _buildTopic() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '话题',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          width: double.infinity,
          height: 38.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Obx(() {
                return controller.topics.isNotEmpty
                    ? Wrap(
                        spacing: 15.w,
                        runSpacing: 0.w,
                        children: controller.topics.map((e) {
                          return Text(
                            '#${e.name}',
                            style: TextStyle(
                              color: COLOR.black,
                              fontSize: 14.w,
                            ),
                          );
                        }).toList(),
                      )
                    : Text(
                        '#选择话题',
                        style: TextStyle(
                          color: COLOR.color_8e8e93,
                          fontSize: 14.w,
                        ),
                      );
              }),
              Row(
                children: <Widget>[
                  Obx(() {
                    return Text(
                      '${controller.topics.length}/3',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                      ),
                    );
                  }),
                  Image.asset(
                    AppImagePath.community_arrow_right,
                    width: 12.w,
                    height: 12.w,
                  ).marginOnly(left: 5.w),
                ],
              ),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
        ).marginOnly(top: 5.w).onOpaqueTap(() {
          Navigator.push(
            Get.context!,
            MaterialPageRoute(
              builder: (context) => TopicSelectPage(
                success: (list) {
                  controller.addTopic(list);
                },
              ),
            ),
          );
        }),
      ],
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w).sliver;
  }

  _buildPrice() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '价格',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          width: double.infinity,
          height: 38.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: TextField(
                  focusNode: controller.priceFocusNode,
                  controller: controller.priceEditingController,
                  maxLines: 1,
                  maxLength: 2,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    controller.priceInputFormatter,
                    LengthLimitingTextInputFormatter(2),
                  ],
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 12.w, horizontal: 10.w),
                    hintText: '设置价格0～10金币，不设置则免费',
                    counterText: '',
                    hintStyle: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 14.w,
                    ),
                    border: InputBorder.none,
                  ),
                  onChanged: (text) {},
                ),
              ),
              Image.asset(
                AppImagePath.community_gold_icon,
                width: 20.w,
                height: 20.w,
              ).marginOnly(right: 10.w),
            ],
          ),
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w, bottom: 100.w).sliver;
  }

  _buildImage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '上传图片',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '（最多上传9张，最大每张1M以内）',
              style: TextStyle(
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
            ),
          ],
        ),
        ImageUpload(
          success: (v) {
            controller.addImages(v);
          },
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 15.w, right: 15.w).sliver;
  }

  _buildVideo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            Text(
              '上传视频',
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '（视频最大为300M）',
              style: TextStyle(
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
            ),
          ],
        ),
        VideoUpload(
          success: (v) {
            controller.addVideo(v);
          },
        ).marginOnly(top: 5.w),
      ],
    ).marginOnly(left: 15.w, top: 15.w, right: 15.w).sliver;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: CustomScrollView(
        slivers: <Widget>[
          _buildImage(),
          _buildVideo(),
          _buildTitle(),
          _buildContent(),
          _buildTopic(),
          _buildPrice(),
        ],
      ).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
