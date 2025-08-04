/*
 * @Author: wdz
 * @Date: 2025-07-11 13:40:36
 * @LastEditTime: 2025-07-11 13:47:19
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/douyin/short_video_player/common/short_v_p_desc_area.dart
 */
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ad/ad_enum.dart';
import '../../../../components/ad/ad_info_model.dart';
import '../../../../components/ad/ad_utils.dart';
import '../../../../components/ad_banner/rect_ad.dart';
import '../../../../components/circle_image.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/expandable/easy_expandable_text.dart';
import '../../../../components/image_view.dart';
import '../../../../components/safe_state.dart';
import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/community/community_model.dart';
import '../../../../routes/routes.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/color.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/dialog_units.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';

///
/// 左边文字区域， 标签，名称，购买信息
///
class ShortVPDescArea extends StatefulWidget {
  final CommunityModel detail;
  final VoidCallback? onTapBuy;
  final VoidCallback? onTapClearMode;
  final bool clearMode;

  const ShortVPDescArea(
    this.detail, {
    super.key,
    this.onTapBuy,
    this.onTapClearMode,
    required this.clearMode,
  });

  @override
  State createState() => _State();
}

class _State extends SafeState<ShortVPDescArea> {
  static var _adClosed = false; // 全局
  CommunityModel get detail => widget.detail;
  late final AdInfoModel? _ad;
  late final StreamSubscription _eventSubs;
  @override
  void initState() {
    super.initState();
    _ad = adHelper.getAdInfo(AdApiType.FLOATING_ICON_BOTTOM_RIGHT);
    _eventSubs = EventBusInst.listen<UserAttentionEvent>((e) {
      setState(() {
        detail.isAttention = e.attention;
      });
    });
  }

  @override
  void dispose() {
    _eventSubs.cancel();
    super.dispose();
  }

  Widget _buildShiKanZhong(int reasonType) => Stack(
        children: [
          Container(
            height: 26.w,
            alignment: Alignment.center,
            padding: EdgeInsets.only(left: 65.w, right: 5.w),
            decoration: BoxDecoration(
              color: COLOR.color_FFC59C.withValues(alpha: 0.5),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.w),
                bottomRight: Radius.circular(10.w),
              ),
            ),
            child: Text(
              reasonType == 2
                  ? '${detail.price!.toStringAsShort()}金币观看完整版'
                  : '开通会员观看完整版',
            ),
          ),
          Positioned(
            left: 0,
            child: ImageView(
              src: AppImagePath.short_shi_kan_zhong,
              width: 63.w,
              height: 26.w,
            ),
          )
        ],
      );

  Widget _buildVipDiscountDesc() => Obx(() {
        ///金币视频 然后我不是VIP身份的时候 才展示这个
        if (Get.find<UserService>().isVIP) return const SizedBox.shrink();
        if (widget.detail.reasonType != 2) return const SizedBox.shrink();
        return Container(
          decoration: BoxDecoration(
            color: COLOR.color_FFC59C.withValues(alpha: 0.5),
            borderRadius: Styles.borderRadius.all(15.w),
          ),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
          alignment: Alignment.center,
          child: Text(
            Consts.vipMaxDiscountTips,
            style: TextStyle(
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ).onTap(() => Get.toVip());
      });

  Widget _buildBuyInfo() {
    if (detail.canWatch!) return const SizedBox.shrink();
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 5.w,
      children: [
        _buildShiKanZhong(detail.reasonType!),
        _buildVipDiscountDesc(),
      ],
    ).onTap(() {
      if (detail.reasonType == 2) {
        widget.onTapBuy?.call();
      } else {
        Get.toVip();
      }
    });
  }

  void _onTapCloseAd() {
    if (_adClosed) return;
    setState(() => _adClosed = true);
  }

  Widget _buildAd() {
    if (_adClosed || _ad == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Image.asset(AppImagePath.short_close_ad, width: 13.w, height: 13.w)
            .onTap(_onTapCloseAd),
        RectAd(_ad, width: 75.w, height: 75.w),
      ],
    );
  }

  Widget _buildBuyInfoRow() => _buildBuyInfo();

  Widget _buildGenderAndAge() => Container(
        decoration: BoxDecoration(
          color: COLOR.color_fc61d9.withValues(alpha: 0.1),
          borderRadius: Styles.borderRadius.all(10.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              detail.creator?.gender == 1
                  ? AppImagePath.community_male
                  : AppImagePath.community_female,
              width: 8.w,
              height: 8.w,
            ),
            Text(
              '${detail.creator?.ageInt ?? 0}',
              style: TextStyle(
                color: COLOR.color_fc61d9,
                fontSize: 10.w,
                fontWeight: FontWeight.w600,
              ),
            ).marginLeft(5.w),
          ],
        ),
      );

  Widget _buildAttention() {
    final isAttention = detail.isAttention ?? false;
    return EasyButton(
      isAttention ? '已关注' : '+关注',
      textStyle: TextStyle(
        color: isAttention ? COLOR.white : COLOR.themeSelectedColor,
        fontSize: 12.w,
      ),
      borderColor: isAttention ? null : COLOR.themeSelectedColor,
      borderWidth: isAttention ? null : 1.w,
      backgroundColor: isAttention ? COLOR.themeSelectedColor : null,
      borderRadius: Styles.borderRadius.all(18.5.w),
      width: 50.w,
      height: 23.w,
      loadingSize: 10.w,
      onTap: () async {
        final ok = await Api.bloggerAttention(
          toUserId: detail.creator?.userId ?? 0,
          isAttention: isAttention,
        );
        if (!ok) return;
        setState(() {
          detail.isAttention = !isAttention;
        });
      },
    );
  }

  Widget _buildProfile() {
    return Row(
      spacing: 5.w,
      children: [
        CircleImage.network(
          detail.creator?.logo,
          size: 40.w,
          onTap: () => Get.toBloggerDetail(userId: detail.creator?.userId ?? 0),
        ),
        Text(
          detail.creator?.nickName ?? '',
          style: TextStyle(color: COLOR.white, fontSize: 15.w),
        ),
        _buildGenderAndAge(),
        _buildAttention(),
      ],
    );
  }

  Widget _buildProfileRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        !widget.clearMode ? _buildProfile() : const SizedBox.shrink(),
        Image.asset(
          widget.clearMode
              ? AppImagePath.short_clear_screen_y
              : AppImagePath.short_clear_screen,
          width: 23.w,
          height: 23.w,
        ).onTap(widget.onTapClearMode),
      ],
    );
  }

  Widget _buildTitle() => EasyExpandableText(
        detail.title ?? '',
        maxLines: 3,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        tagLinesBeforeText: true,
        tagLines: detail.topicNames?.isNotEmpty == true
            ? [
                EasyExpandableTextTagLine(
                  [
                    EasyExpandableTextTag(
                      '#${detail.topicNames!.first}',
                      onTap: () =>
                          // Get.toTopicDetail(topic: detail.topicNames!)
                          Get.toTopicDetail(
                              topic: detail.topicNames!.first ?? ''),
                    )
                  ],
                  style: TextStyle(
                    color: COLOR.themeSelectedColor,
                    fontSize: 14.w,
                  ),
                ),
              ]
            : null,
      ).onTap(() => Get.toCommunityDetail(
          dynamicId: widget.detail.dynamicId ?? 0,
          communityList: [],
          postList: []));

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!widget.clearMode) _buildAd().centerRight,
        if (!widget.clearMode) _buildBuyInfoRow(),
        _buildProfileRow(),
        if (!widget.clearMode) _buildTitle(),
      ],
    );
  }
}
