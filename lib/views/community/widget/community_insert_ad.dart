import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/ad/ad_info_model.dart';

class CommunityInsertAd extends StatelessWidget {
  CommunityInsertAd({
    super.key,
    required this.address,
  });

  final AdApiType address;
  var ad = AdInfoModel.fromJson({});

  @override
  Widget build(BuildContext context) {
    var ad = AdUtils().getAdInfo(address);
    var adImage = '';
    var adId = "";
    if (ad != null) {
      adImage = ad.adImage ?? '';
      adId = ad.adId;
    }
    return Stack(
      children: <Widget>[
        ImageView(
          src: adImage,
          width: double.infinity,
          height: 100.w,
          borderRadius: Styles.borderRadius.s,
        ),
        Positioned(
          top: 5,
          right: 5,
          child: Container(
            width: 35.w,
            height: 17.w,
            decoration: BoxDecoration(
              color: COLOR.color_222223_80,
              borderRadius: BorderRadius.circular(8.w),
            ),
            child: Center(
              child: Text(
                '广告',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 10.w,
                ),
              ),
            ),
          ),
        ),
      ],
    ).onOpaqueTap(() {
      if (ad != null) {
        kAdjump(ad);
      }
    });
  }
}
