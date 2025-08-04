import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/community_info_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/list/community_image_viewer_page.dart';

class CommunityInfoCell extends StatelessWidget {
  const CommunityInfoCell({
    super.key,
    required this.model,
    required this.pictures,
    required this.community,
    required this.communityList,
  });

  final CommunityInfoModel model;
  final CommunityModel community;
  final List<String> pictures;
  final List<CommunityModel> communityList;

  Widget _buildTextMode() {
    return Text(
      model.text ?? '',
      style: TextStyle(
        color: COLOR.black,
        fontSize: 13.w,
        height: 1.5,
      ),
    ).marginOnly(bottom: 5.w);
  }

  Widget _buildPictureMode() {
    return ImageView(
      src: model.image ?? '',
      width: double.infinity,
      height: 200.w,
      borderRadius: Styles.borderRadius.s,
    ).marginOnly(bottom: 5.w).onOpaqueTap(() {
      Navigator.push(
        Get.context!,
        MaterialPageRoute(
          builder: (context) => CommunityImageViewerPage(
            model: community,
            images: pictures,
            index: model.index,
          ),
        ),
      );
    });
  }

  Widget _buildVideoMode() {
    return Stack(
      children: <Widget>[
        ImageView(
          src: model.video?.coverImg ?? '',
          width: double.infinity,
          height: 195.w,
          borderRadius: Styles.borderRadius.s,
        ),
        Positioned.fill(
          child: Center(
            child: Image.asset(
              AppImagePath.community_video_play,
              width: 46.w,
              height: 46.w,
              fit: BoxFit.fill,
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: Text(
            Utils.secondsToTime(model.video?.playTime ?? 0),
            style: TextStyle(
              fontSize: 12.w,
              color: COLOR.white,
            ),
          ).marginOnly(right: 5.w, bottom: 5.w),
        ),
      ],
    ).marginOnly(bottom: 5.w).onOpaqueTap(() {
      if (!model.isVideo) return;
      Get.toDouYin(dynamicId: community.dynamicId);
    });
  }

  @override
  Widget build(BuildContext context) => switch (model.type) {
        0 => _buildTextMode(),
        1 => _buildPictureMode(),
        2 => _buildVideoMode(),
        _ => const SizedBox.shrink(),
      };
}
