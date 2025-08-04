import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/ad_jump.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ad/ad_info_model.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/image_view.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';

class ShortVPAdCell extends StatelessWidget {
  final AdInfoModel ad;
  const ShortVPAdCell(this.ad, {super.key});

  Widget _buildAdFlag() => Container(
        decoration: BoxDecoration(
            color: COLOR.white.withValues(alpha: 0.75),
            borderRadius: Styles.borderRadius.all(3.w)),
        alignment: Alignment.center,
        child: Text(
          '广告',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 13.w,
          ),
        ),
      );

  Widget _buildDesc() => Text(
        ad.adDescription ?? '',
        style: TextStyle(
          color: COLOR.white,
          fontWeight: FontWeight.w500,
          fontSize: 14.w,
        ),
      );

  Widget _buildBtn() => EasyButton.child(
        Text(
          ad.adName ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        width: 216.w,
        height: 36.w,
        backgroundColor: COLOR.color_ff004e,
        borderRadius: Styles.borderRadius.all(8.w),
      );

  Widget _buildUILayer() => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAdFlag(),
          _buildDesc(),
          _buildBtn(),
        ],
      );

  @override
  Widget build(BuildContext context) => Stack(
        children: [
          ImageView(
            src: ad.adImage ?? '',
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned(
            bottom: 0,
            child: SafeArea(
              top: false,
              child: _buildUILayer()
                  .marginOnly(left: 14.w, right: 14.w, bottom: 15.w),
            ),
          )
        ],
      ).onOpaqueTap(() => kAdjump(ad));
}
