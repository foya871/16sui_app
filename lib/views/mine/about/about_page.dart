import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/rich_text_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/app_utils.dart';
import 'package:years_old_16/utils/color.dart';

import '../../../model/mine/official_community_model.dart'
    show OfficialCommunityModel;
import 'about_page_controller.dart';

class AboutPage extends GetView<AboutPageController> {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('关于我们')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          15.verticalSpace,
          _buildTitleView('官方用户交流社区群'),
          5.verticalSpace,
          _buildDescView('一起看片 一起分享心得'),
          5.verticalSpace,
          Obx(() => _buildListView(controller.officialGroup)),
          20.verticalSpace,
          _buildTitleView('商务合作'),
          5.verticalSpace,
          _buildDescView('代理合作/商务合作'),
          5.verticalSpace,
          Obx(() => _buildListView(controller.businessCooperation)),
          20.verticalSpace,
          Row(
            children: [
              _buildTitleView('永久网址：'),
              15.horizontalSpace,
              Obx(() =>
                  _buildTitleView(controller.permanentAddressDomain.value)),
            ],
          ),
          20.verticalSpace,
          _buildTitleView('16岁粉丝交友群'),
          5.verticalSpace,
          RichTextView(
            text: "👏16岁粉丝交友聊骚群在【爱聊app】上线啦！快来加入我们一起玩吧！🔍搜索群号：2242085351"
                "\n\n【爱聊app】是16岁官方自主研发的聊天软件，数据加密，安全有保证。❗️不建议外部分享，仅供16岁粉丝内部交流使用。"
                "\n\n【爱聊app】下载地址：点击下方链接，到浏览器打开(IOS下载后-打开系统设置-点击已下载描述文件，进入安装)"
                "\nhttps://16.xffprlftlx.work/16sui-4800"
                "\n\n期待你来❤️",
            style: TextStyle(color: COLOR.black, fontSize: 14.w),
            specifyTexts: const [
              '2242085351',
              'https://16.xffprlftlx.work/16sui-4800',
            ],
            highlightStyle:
                TextStyle(color: COLOR.color_63d2ff, fontSize: 14.w),
            maxLines: 20,
            onTap: (value) {
              if (value == '2242085351') {
                AppUtils.copyToClipboard(value);
              } else {
                jumpExternalAddress(value, null);
              }
            },
          ),
          20.verticalSpace,
        ],
      ),
    );
  }

  _buildTitleView(String title) {
    return TextView(text: title, fontSize: 18.w, color: COLOR.black);
  }

  _buildDescView(String value) {
    return TextView(text: value, fontSize: 15.w, color: COLOR.color_8e8e93);
  }

  _buildListView(List<OfficialCommunityModel> list) {
    return list.isEmpty
        ? const SizedBox.shrink()
        : AppBgView(
            radius: 5.w,
            backgroundColor: COLOR.color_f3f5f8,
            padding: EdgeInsets.all(15.w),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemBuilder: (context, index) {
                return _buildItemView(
                    list[index].name ?? "", list[index].link ?? "");
              },
              separatorBuilder: (context, index) => 15.verticalSpace,
            ),
          );
  }

  _buildItemView(String name, String link) {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.app_default_telegram,
          width: 40.w,
          height: 40.w,
        ),
        10.horizontalSpace,
        Expanded(
          child: TextView(
            text: name,
            fontSize: 15.w,
            color: COLOR.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        AppBgView(
          width: 80.w,
          height: 30.w,
          radius: 15.w,
          backgroundColor: COLOR.themeSelectedColor,
          text: "立即加入",
          textColor: COLOR.white,
          textSize: 14.w,
          onTap: () {
            jumpExternalAddress(link, null);
          },
        ),
      ],
    );
  }
}
