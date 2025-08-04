import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/community_video_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

import 'community_image_viewer_page.dart';

class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.model,
    required this.success,
    this.isBlogger,
  });

  final CommunityModel model;
  final Function success;
  final bool? isBlogger;
  var pictures = <String>[];
  var images = <String>[];
  var hasVideo = false;
  var video = CommunityVideoModel.fromJson({});
  var coverImg = '';

  void setPicture() {
    if (model.contents != null) {
      for (final content in model.contents!) {
        switch (content.type!) {
          case 1:
            final list = content.images ?? [];
            for (final img in list) {
              pictures.add(img);
              images.add(img);
            }
            break;

          case 2:
            if (content.video != null) {
              hasVideo = true;
              video = content.video!;
              coverImg = video.coverImg ?? '';
            }
            break;
        }
      }

      if (hasVideo) {
        if (pictures.isNotEmpty && pictures.length >= 6) {
          pictures = pictures.sublist(0, 6);
        }
        pictures.add(video.coverImg ?? '');
      }
      if (pictures.length >= 6) {
        pictures = pictures.sublist(0, 6);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    if (pictures.isEmpty) return const SizedBox.shrink();
    return pictures.length == 1
        ? Stack(
            children: <Widget>[
              ImageView(
                src: pictures[0],
                width: double.infinity,
                height: 200.w,
                borderRadius: Styles.borderRadius.s,
              ),
              if (hasVideo == true)
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Image.asset(
                      AppImagePath.community_video_play,
                      width: 40.w,
                      height: 40.w,
                    ),
                  ),
                ),
              if (hasVideo == true)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 38.w,
                    alignment: Alignment.bottomRight,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImagePath.app_default_gradient),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      Utils.secondsToTime(video.playTime ?? 0),
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 12.w,
                      ),
                    ).marginOnly(right: 5.w, bottom: 5.w),
                  ),
                ),
            ],
          ).marginOnly(top: 5.w).onOpaqueTap(() {
            if (model.dynamicType == 3 || model.dynamicType == 4) {
              success();
              return;
            }
            if (hasVideo) {
              // final videos = <CommunityModel>[];
              // videos.add(model);
              // Get.toShortVideoPlay(videos, initId: model.dynamicId);
              Get.toDouYin(dynamicId: model.dynamicId);
              return;
            }
            Navigator.push(
              Get.context!,
              MaterialPageRoute(
                builder: (context) => CommunityImageViewerPage(
                  model: model,
                  images: images,
                  index: 0,
                ),
              ),
            );
          })
        : Wrap(
            spacing: 5.w,
            runSpacing: 5.w,
            children: pictures.asMap().entries.map((e) {
              return Stack(
                children: <Widget>[
                  ImageView(
                    src: e.value,
                    width:
                    isBlogger == true
                    ? (ScreenUtil().screenWidth - 40.w) / 3
                    : (ScreenUtil().screenWidth - 30.w) / 3,
                    height:
                    isBlogger == true
                    ? (ScreenUtil().screenWidth - 40.w) / 3
                    : (ScreenUtil().screenWidth - 30.w) / 3,
                    borderRadius: Styles.borderRadius.s,
                  ),
                  if (e.key == pictures.length - 1 && hasVideo)
                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Image.asset(
                          AppImagePath.community_video_play,
                          width: 40.w,
                          height: 40.w,
                        ),
                      ),
                    ),
                ],
              ).onOpaqueTap(() {
                if (model.dynamicType == 3 || model.dynamicType == 4) {
                  success();
                  return;
                }
                if (e.key == pictures.length - 1 && hasVideo) {
                  final videos = <CommunityModel>[];
                  videos.add(model);
                  // Get.toShortVideoPlay(videos, initId: model.dynamicId);
                  Get.toDouYin(dynamicId: model.dynamicId);
                  return;
                }
                Navigator.push(
                  Get.context!,
                  MaterialPageRoute(
                    builder: (context) => CommunityImageViewerPage(
                      model: model,
                      images: images,
                      index: e.key,
                    ),
                  ),
                );
              });
            }).toList(),
          ).marginOnly(top: 5.w);
  }
}
