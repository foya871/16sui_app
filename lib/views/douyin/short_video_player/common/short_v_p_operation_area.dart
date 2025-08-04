import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../components/ad/ad_enum.dart';
import '../../../../components/ad/ad_info_model.dart';
import '../../../../components/ad/ad_utils.dart';
import '../../../../components/ad_banner/rect_ad.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/safe_state.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/community/community_model.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'short_v_p_cell_controller.dart';

///
/// 右边操作 右侧广告, 关注, 收藏，评论，分享, 选线
///
class ShortVPOperationArea extends StatefulWidget {
  final CommunityModel base;
  final ValueCallback<CdnRsp>? onTapLine;
  final ShortVPCellController controller;
  final VoidCallback? onTapClearMode;

  const ShortVPOperationArea(this.base,
      {super.key,
      required this.controller,
      this.onTapLine,
      this.onTapClearMode});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPOperationArea> {
  // VideoDetail get detail => widget.detail;
  CommunityModel get base => widget.base;
  AdInfoModel? ad;
  static var _adClosed = false; // 全局

  @override
  void initState() {
    ad = AdUtils().getAdInfo(AdApiType.INVALID);
    super.initState();
  }

  Widget _buildBtn({
    required String name,
    required String icon,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        EasyButton.child(
          Image.asset(
            icon,
            fit: BoxFit.fitWidth,
          ),
          width: 30.w,
          height: 30.w,
          loadingSize: 10.w,
          onTap: onTap,
        ),
        if (name.isNotEmpty) ...[
          SizedBox(height: 2.w),
          Text(
            name,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 12.w),
          )
        ]
      ],
    );
  }

  Widget _buildAd() => Stack(
        clipBehavior: Clip.none,
        children: [
          RectAd.square(ad!, size: 70.w),
          Positioned(
            child: Image.asset(
              AppImagePath.short_close_ad,
              width: 18.w,
              height: 18.w,
            ).onTap(() {
              setState(() {
                _adClosed = true;
              });
            }),
          )
        ],
      );

  // Widget _buildLogo() => Stack(
  //       clipBehavior: Clip.none,
  //       children: [
  //         CircleImage.network(
  //           base.logo,
  //           size: 44.w,
  //           borderSize: 1.w,
  //           borderColor: COLOR.white,
  //           onTap: () {
  //             // Get.toUserPage(userId: base.userId)
  //           },
  //         ),
  //         Positioned(
  //           right: 12.w,
  //           bottom: -8.w,
  //           child: EasyButton.child(
  //             Image.asset(
  //               base.attention
  //                   ? AppImagePath.short_attention_y
  //                   : AppImagePath.short_attention,
  //             ),
  //             width: 19.w,
  //             height: 19.w,
  //             loadingSize: 5.w,
  //             onTap: _onTapAttention,
  //           ),
  //         ),
  //       ],
  //     );
  // Widget _buildLike() => _buildBtn(
  //       name: base.fakeLikes == 0
  //           ? '点赞'
  //           : Utils.numFmt(base.fakeLikes, upper: true),
  //       icon: base.like == true
  //           ? AppImagePath.short_like_y
  //           : AppImagePath.short_like,
  //       onTap: _onTapLike,
  //     );

  // Widget _buildComment() => _buildBtn(
  //       name: base.commentNum == 0
  //           ? '评论'
  //           : Utils.numFmt(base.commentNum, upper: true),
  //       icon: AppImagePath.short_comment,
  //       onTap: ShortCommentBottomSheet(base.videoId).show,
  //     );

  // Widget _buildWatchNum() => _buildBtn(
  //       name: Utils.numFmt(base.fakeWatchNum, upper: true),
  //       icon: AppImagePath.short_watch_num,
  //       onTap: () {},
  //     );

  // Widget _buildMoreHorizontal() => _buildBtn(
  //       name: '更多',
  //       icon: AppImagePath.short_more_horizontal,
  //       onTap: () {
  //         ShortSettingsBottomSheet(base).show();
  //       },
  //     );

  Widget _buildClearScreen() => _buildBtn(
        name: '',
        icon: AppImagePath.short_clear_screen,
        onTap: () => widget.onTapClearMode?.call(),
      );

  @override
  Widget build(BuildContext context) {
    final noneClearMode = !widget.controller.clearMode.value;
    return Column(
      children: [
        if (ad != null && !_adClosed) _buildAd().marginBottom(7.w),
        // if (noneClearMode) _buildLogo(),
        // if (noneClearMode) _buildLike(),
        // if (noneClearMode) _buildComment(),
        // if (noneClearMode) _buildWatchNum(),
        // if (noneClearMode) _buildMoreHorizontal(),
        _buildClearScreen(),
        // if (noneClearMode) const ShortVPSpinAd(),
      ].joinHeight(15.w),
    );
  }
}
