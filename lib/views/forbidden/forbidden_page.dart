/*
 * @Author: wangdazhuang
 * @Date: 2025-02-22 13:58:01
 * @LastEditTime: 2025-02-26 20:05:04
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /years_old_16/lib/views/forbidden/forbidden_page.dart
 */
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/home/home_page.dart';

import '../../services/user_service.dart';
import '../../utils/color.dart';

class ForbiddenPage extends StatelessWidget {
  const ForbiddenPage({super.key});

  Widget _buildMask() => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          alignment: Alignment.center,
          color: Colors.black.withValues(alpha: 0.3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text:
                    "全网封禁 \n全球真实稀缺资源、真实校园灵异事件\n萝莉岛、N号房、缅北暗黑 等等…\n\n仅供内部观看，禁止分享",
                style: TextStyle(
                  fontSize: 17.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              30.verticalSpace,
              AppBgView(
                text: "开通萝莉岛王者永久卡/至尊永久卡",
                backgroundColor: COLOR.color_63d2ff,
                borderRadius: BorderRadius.circular(20.w),
                textColor: COLOR.white,
                textSize: 15.w,
                width: 260.w,
                height: 40.w,
              ),
            ],
          ),
        ).onTap(Get.toVip),
      );

  Widget _buildBody() => Stack(
        children: [
          const HomePage(forbidden: true),
          Obx(
            () {
              final ok = Get.find<UserService>().isForbiddenVip;
              if (!ok) {
                return _buildMask();
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        resizeToAvoidBottomInset: false,
        // appBar: AppBar(
        //   centerTitle: true,
        //   automaticallyImplyLeading: false,
        //   titleSpacing: 0,
        //   toolbarHeight: kToolbarHeight,
        //   title: SizedBox(
        //     height: 1.w,
        //   ),
        // ),
        body: _buildBody(),
      );
}
