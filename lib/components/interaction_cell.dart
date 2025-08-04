import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../generate/app_image_path.dart';
import '../model/community/community_model.dart';
import '../model/notice/notice_model.dart';
import '../utils/color.dart';
import '../utils/utils.dart';
import 'app_bg_view.dart';
import 'image_view.dart';

class InteractionCell extends StatefulWidget {
  final NoticeModel model;

  const InteractionCell({super.key, required this.model});

  @override
  State<InteractionCell> createState() => _InteractionCellState();
}

class _InteractionCellState extends State<InteractionCell> {
  var isAttention = false.obs;

  @override
  void initState() {
    isAttention.value = widget.model.isAttention ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///用户信息
        _buildUserInfoView(),
        5.verticalSpace,

        ///内容
        TextView(
          text: widget.model.informationType == 4
              ? widget.model.content ?? ""
              : widget.model.msgActionDesc ?? "",
          color: COLOR.black,
          fontSize: 13.w,
          textAlign: TextAlign.start,
        ).marginLeft(widget.model.informationType == 4 ? 0 : 45.w),
        5.verticalSpace,

        ///定位、点赞、评论等、
        _buildOperationView(),
        widget.model.informationType == 4 ? 5.verticalSpace : 0.verticalSpace,

        ///引用
        _buildQuoteView(),
      ],
    ).onOpaqueTap(() {
      List<CommunityModel> list = [
        CommunityModel(
          dynamicId: widget.model.quoteMsg?.quoteSubId ?? 0,
          dynamicType: widget.model.quoteMsg?.quoteSubImgType ?? 0,
        ),
      ];
      Get.toCommunityDetail(
        dynamicId: widget.model.quoteMsg?.quoteSubId ?? 0,
        communityList: list,
        postList: list,
      );
    });
  }

  ///用户信息
  _buildUserInfoView() {
    return Row(
      children: [
        ImageView(
          src: widget.model.producerLogo ?? "",
          width: 40.w,
          height: 40.w,
          borderRadius: BorderRadius.circular(20.w),
          defaultPlace: AppImagePath.app_default_avatar,
        ),
        5.horizontalSpace,
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TextView(
                  text: widget.model.producerName ?? "",
                  color: COLOR.color_111316,
                  fontSize: 15.w,
                ),
                5.horizontalSpace,
                AppBgView(
                  height: 15.w,
                  radius: 7.5.w,
                  backgroundColor: widget.model.gender == 1
                      ? COLOR.color_fc61d9.withValues(alpha: 0.1)
                      : COLOR.themeSelectedColor.withValues(alpha: 0.1),
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    children: [
                      widget.model.gender == 3
                          ? TextView(
                              text: "保密",
                              color: COLOR.color_999999,
                              fontSize: 10.w,
                            )
                          : ImageView(
                              src: widget.model.gender == 1
                                  ? AppImagePath.home_female
                                  : AppImagePath.home_male,
                              width: 10.w,
                            ),
                      5.horizontalSpace,
                      TextView(
                        text: '${widget.model.age ?? 16}',
                        color: widget.model.gender == 1
                            ? COLOR.color_fc61d9
                            : COLOR.themeSelectedColor,
                        fontSize: 10.w,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            5.verticalSpace,
            TextView(
              text: Utils.dateAgo('${widget.model.createdAt}'),
              color: COLOR.color_8e8e93,
              fontSize: 12.w,
            ),
          ],
        ),
        const Spacer(),
        _buildButtonView('私聊', onTap: () {
          Get.toBloggerDetail(userId: widget.model.producerUserId ?? 0);
        }),
        10.horizontalSpace,
        Obx(() =>
            _buildButtonView(isAttention.value ? "已关注" : '+ 关注', onTap: () {
              attention(widget.model.producerUserId ?? 0);
            })),
      ],
    );
  }

  _buildButtonView(String text, {Function()? onTap}) {
    return AppBgView(
      width: 50.w,
      height: 23.w,
      radius: 12.w,
      border: Border.all(color: COLOR.themeSelectedColor, width: 1.w),
      text: text,
      textColor: COLOR.themeSelectedColor,
      textSize: 12.w,
      onTap: onTap,
    );
  }

  _buildOperationView() {
    if (widget.model.informationType != 4) {
      return const SizedBox.shrink();
    }
    return Row(
      children: [
        Expanded(
            flex: 1,
            child: _buildOperationItemView(
                AppImagePath.community_city, widget.model.cityName ?? "")),
        Expanded(
            flex: 1,
            child: _buildOperationItemView(AppImagePath.community_praise_no,
                Utils.numFmt(widget.model.likeNum ?? 0))),
        Expanded(
            flex: 1,
            child: _buildOperationItemView(AppImagePath.community_comment,
                Utils.numFmt(widget.model.commentNum ?? 0))),
      ],
    );
  }

  _buildOperationItemView(String imagePath, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ImageView(
          src: imagePath,
          width: 13.w,
          height: 13.w,
        ),
        5.horizontalSpace,
        TextView(
          text: text,
          fontSize: 13.w,
          color: COLOR.color_8e8e93,
        ),
      ],
    );
  }

  _buildQuoteView() {
    return AppBgView(
      backgroundColor: COLOR.color_f3f5f8,
      radius: 5.w,
      margin:
          EdgeInsets.only(left: widget.model.informationType == 4 ? 0 : 45.w),
      padding: EdgeInsets.all(12.w),
      child: Row(
        children: [
          widget.model.quoteMsg?.quoteSubImgType == 1
              ? ImageView(
                  src: widget.model.quoteMsg?.quoteSubImg ?? "",
                  width: 30.w,
                  height: 30.w,
                  borderRadius: BorderRadius.circular(5.w),
                )
              : const SizedBox.shrink(),
          widget.model.quoteMsg?.quoteSubImgType == 1
              ? 5.horizontalSpace
              : const SizedBox.shrink(),
          Expanded(
            child: TextView(
              text: widget.model.quoteMsg?.quoteSubContent ?? "",
              color: COLOR.black,
              fontSize: 13.w,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  attention(int toUserId) {
    Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention.value,
    ).then((isSuccess) {
      if (isSuccess) {
        isAttention.value = !isAttention.value;
      }
    });
  }
}
