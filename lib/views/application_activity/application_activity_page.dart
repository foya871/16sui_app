import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/app_utils.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/views/application_activity/application_child_view.dart';

import '../../components/ad/ad_enum.dart';
import '../../components/ad_banner/ad_banner.dart';
import '../../generate/app_image_path.dart';
import '../../utils/ad_jump.dart';
import '../../utils/enum.dart';
import 'application_activity_tab_page_controller.dart';

class ApplicationActivityPage
    extends GetView<ApplicationActivityTabPageController> {
  const ApplicationActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.scaffoldBg,
      appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.black,
            ),
            onPressed: () => Get.back(),
          ),
          automaticallyImplyLeading: true,
          titleSpacing: 0,
          toolbarHeight: 50.w,
          centerTitle: true,
          title: _buildTabBar()),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Obx(() {
      return controller.isTabControllerReady.value
          ? Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                children: [
                  const AdBanner(adress: AdApiType.TOP_BANNER),
                  10.verticalSpace,
                  buildMarkContact(),
                  10.verticalSpace,
                  Expanded(child: _buildTabView()),
                ],
              ),
            )
          : const SizedBox();
    });
  }

  _buildTabBar() {
    return Obx(() {
      //懒加载，并未预先获取数据
      return controller.isTabControllerReady.value
          ? TabBar(
              tabs: controller.tabs,
              controller: controller.tabController,
              dividerHeight: 0,
              labelStyle:
                  TextStyle(fontSize: 18.w, fontWeight: FontWeight.w600),
              unselectedLabelStyle:
                  TextStyle(fontSize: 18.w, fontWeight: FontWeight.normal),
              tabAlignment: TabAlignment.center,
              labelColor: COLOR.themeSelectedColor,
              unselectedLabelColor: COLOR.color_676C73,
              indicatorColor: COLOR.themeSelectedColor,
              indicator: UnderlineTabIndicator(
                borderSide:
                    BorderSide(width: 2.w, color: COLOR.themeSelectedColor),
                insets: EdgeInsets.symmetric(horizontal: 30.w),
              ),
              indicatorPadding: EdgeInsets.only(bottom: 5.w),
            )
          : const SizedBox();
    });
  }

  _buildTabView() {
    return TabBarView(
      controller: controller.tabController,
      children: List.generate(controller.mList.length, (index) {
        return ApplicationChildView(
                tabIndex: index, classifyId: controller.getClassifyId(index))
            .keepAlive;
      }),
    );
  }

  //顶部商务合作
  buildMarkContact() {
    return Obx(() {
      return GestureDetector(
        onTap: () => jumpExternalAddress(controller.contact.value, null),
        child: Container(
          width: 1.sw,
          padding: EdgeInsets.symmetric(vertical: 9.w, horizontal: 10.w),
          decoration: BoxDecoration(
              color: COLOR.color_f3f5f8,
              borderRadius: BorderRadius.all(Radius.circular(10.w))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("商务合作联系(纸飞机):${controller.contact.value}",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14.w,
                  )),
              GestureDetector(
                onTap: () => AppUtils.copyToClipboard(controller.contact.value),
                child: Icon(
                  Icons.copy,
                  size: 14.w,
                  color: Colors.grey,
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
