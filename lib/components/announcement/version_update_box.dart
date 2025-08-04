import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../generate/app_image_path.dart';
import '../../model/advertisements/app_update.dart';
import '../../utils/ad_jump.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';
import '../text_view.dart';

class VersionUpdateBox extends StatelessWidget {
  final AppUpdateModel model;
  final VoidCallback? dismiss;
  final String? androidApkURL;
  const VersionUpdateBox({
    super.key,
    required this.model,
    this.dismiss,
    this.androidApkURL,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 348.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(AppImagePath.ann_update_bg), fit: BoxFit.fill),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: "发现版本",
            color: Colors.black,
            fontSize: 25.w,
            fontWeight: FontWeight.bold,
          ),
          5.verticalSpaceFromWidth,
          TextView(
            text: "V${model.versionNum ?? ''}",
            color: Colors.black,
            fontSize: 25.w,
            fontWeight: FontWeight.bold,
          ),
          10.verticalSpaceFromWidth,
          Image.asset(AppImagePath.ann_update_tip, width: 210.w, height: 40.w),
          10.verticalSpaceFromWidth,
          Expanded(
            child: SingleChildScrollView(
              child: Text.rich(
                  TextSpan(
                    children: contextLink(
                      " ${model.info}",
                      TextStyle(color: COLOR.color_08b4fd, fontSize: 14.w),
                    ),
                  ),
                  style: TextStyle(color: Colors.black, fontSize: 12.w)),
            ),
          ),
          10.w.verticalSpaceFromWidth,
          SizedBox(
            width: 308.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                EasyButton(
                  '立即体验新版本',
                  backgroundColor: COLOR.color_08b4fd,
                  width: 200.w,
                  height: 37.w,
                  borderRadius: BorderRadius.circular(18.5.w),
                  textStyle: kTextStyle(Colors.white,
                      fontsize: 15.w, weight: FontWeight.bold),
                  onTap: () {
                    if (androidApkURL != null) {
                      ///
                      jumpExternalAddress(androidApkURL!, null);
                    } else {
                      ///
                      jumpExternalAddress(model.link ?? '', null);
                    }
                  },
                ),
                5.verticalSpaceFromWidth,
                if (model.isForceUpdate == false)
                  EasyButton(
                    '稍后更新',
                    backgroundColor: COLOR.transparent,
                    width: 200.w,
                    height: 37.w,
                    textStyle: kTextStyle(COLOR.color_08b4fd,
                        fontsize: 15.w, weight: FontWeight.bold),
                    onTap: dismiss,
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
