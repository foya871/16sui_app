/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-21 11:08:36
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-23 22:50:52
 * @FilePath: /dou_yin_jie_mi_app/lib/views/same_city/card_view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/meet/meet_user_list_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/meet/meet_controller.dart';

class CardView extends StatefulWidget {
  const CardView(
      {super.key, required this.model, required this.filteredCityAction});

  final MeetUserListModel model;
  final Function(String) filteredCityAction;

  @override
  State<CardView> createState() => _CardViewState();
}

class _CardViewState extends State<CardView> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  // var isBlur = true;
  final MeetController controller = Get.find();

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.model.bgImgs.length, (index) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 1),
            width: 30.w,
            height: 3,
            decoration: BoxDecoration(
              color: _currentIndex == index
                  ? Colors.white
                  : Colors.white.withAlpha((0.3 * 255).toInt()),
              borderRadius: BorderRadius.circular(2.5),
            ),
          ),
        );
      }),
    );
  }

  _buildTopItems() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        EasyButton(
          "${widget.model.lockNum}人喜欢",
          textStyle: const TextStyle(color: Colors.white, fontSize: 12),
          height: 20.w,
          minWidth: 50.w,
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          backgroundColor: COLOR.color_111316.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(2.w),
        ),
        EasyButton(
          "免费翻牌子",
          textStyle: TextStyle(
            color: Colors.white,
            fontSize: 12.w,
            fontWeight: FontWeight.w500,
          ),
          height: 20.w,
          minWidth: 50.w,
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          backgroundColor: COLOR.color_FF4a78,
          borderRadius: BorderRadius.circular(20.w / 2),
          onTap: () {
            // setState(() => isBlur = false);
            // if (controller.autoJump2Detail.value) {
            Get.toMeetDetail(meetUserId: widget.model.meetUserId!);
            // }
          },
        ),
      ],
    );
  }

  Widget tagView(String text, Color textColor, Color backgroundColor) {
    return EasyButton(
      text,
      textStyle: TextStyle(color: textColor, fontSize: 12),
      height: 22.w,
      minWidth: 40.w,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      backgroundColor: backgroundColor,
      borderRadius: BorderRadius.circular(4.w),
    );
  }

  _buildUserTagsView() {
    return Row(
      spacing: 5.w,
      children: [
        tagView(widget.model.cityName ?? "", COLOR.color_111316,
            COLOR.color_FFC59C),
        tagView("年龄${widget.model.age}", COLOR.white, COLOR.black),
        if (widget.model.bust != null)
          tagView("${widget.model.bust}罩杯", COLOR.white,
              Colors.white.withValues(alpha: 0.2)),
        if (widget.model.heightNum != null)
          tagView("身高${widget.model.heightNum}", COLOR.white,
              Colors.white.withValues(alpha: 0.2)),
      ],
    );
  }

  _buildUserInfoView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: widget.model.nickName ?? "",
          fontSize: 23,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          maxLines: 2,
        ),
        TextView(
          text: "擅长技能：${widget.model.serviceTags?.join(" ")}",
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        )
      ],
    );
  }

  Widget _buildGradient() {
    return Container(
      height: 176.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10.w),
          bottomRight: Radius.circular(10.w),
        ),
        image: const DecorationImage(
          image: AssetImage(AppImagePath.app_default_gradient),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Positioned.fill(
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            children: widget.model.bgImgs.map((img) {
              return ImageView(
                src: img.url ?? "",
                borderRadius: BorderRadius.circular(19.w),
                fit: BoxFit.cover,
              ).onOpaqueTap(() {
                Get.toMeetDetail(meetUserId: widget.model.meetUserId!);
              });
            }).toList(),
          ),
        ),
        // if (isBlur)
        //   ClipRRect(
        //     borderRadius: BorderRadius.circular(19.w),
        //     child: BackdropFilter(
        //       filter: ImageFilter.blur(
        //         sigmaX: 30.0, // X轴模糊程度
        //         sigmaY: 30.0, // Y轴模糊程度
        //       ),
        //       child: const SizedBox(
        //         width: double.infinity,
        //         height: double.infinity,
        //       ),
        //     ),
        //   ),
        _buildGradient(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            12.w.verticalSpace,
            _buildIndicator(),
            5.w.verticalSpace,
            _buildTopItems(),
            const Spacer(),
            _buildUserInfoView(),
            5.w.verticalSpace,
            _buildUserTagsView(),
            60.w.verticalSpace,
          ],
        ).paddingHorizontal(10.w),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
