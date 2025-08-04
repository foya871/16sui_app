import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

class CommunityTextAd extends StatelessWidget {
  CommunityTextAd({
    super.key,
    required this.address,
  });

  final AdApiType address;
  var ads = [];

  String initColor(int idx) {
    if (idx % 5 == 0) {
      return '#f5114c';
    }
    if (idx % 2 == 1) {
      return '#088aff';
    }
    return '#00cb03';
  }

  @override
  Widget build(BuildContext context) {
    ads = AdUtils().getAdLoadInOrder(address);
    return Wrap(
      spacing: 5.w,
      runSpacing: 5.w,
      children: ads.asMap().entries.map((v) {
        var ad = v.value;
        return Container(
          width: (ScreenUtil().screenWidth - 30.w) / 3,
          height: 38.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: COLOR.hexColor(initColor(v.key))),
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: Text(
            '${v.value.adName}',
            style: TextStyle(
              fontSize: 14.w,
              fontWeight: FontWeight.w600,
              color: COLOR.hexColor(initColor(v.key)),
            ),
          ),
        ).onOpaqueTap(() {
          kAdjump(v.value);
        });
      }).toList(),
    );
  }
}
