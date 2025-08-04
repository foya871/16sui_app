import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/reward/reward_dialog.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  var creator = CreatorModel.fromJson({});

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final result = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );

    if (result) {
      setState(() {
        if (isFavorite == true) {
          widget.model.favorites = (widget.model.favorites! - 1);
        } else {
          widget.model.favorites = (widget.model.favorites! + 1);
        }
        widget.model.isFavorite = !isFavorite;
      });
    }
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );

    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.likes = (widget.model.likes! - 1);
        } else {
          widget.model.likes = (widget.model.likes! + 1);
        }
        widget.model.isLike = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.model.creator != null) {
      creator = widget.model.creator!;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              widget.model.isFavorite == true
                  ? AppImagePath.community_collect
                  : AppImagePath.community_collect_no,
              width: 13.w,
              height: 13.w,
            ).marginOnly(top: 1.w),
            Text(
              '${widget.model.favorites ?? 0}',
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ).marginOnly(left: 5.w, top: 5.w),
          ],
        ).onOpaqueTap(() {
          communityFavorite(
              widget.model.dynamicId ?? 0, widget.model.isFavorite ?? false);
        }),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              widget.model.isLike == true
                  ? AppImagePath.community_praise
                  : AppImagePath.community_praise_no,
              width: 13.w,
              height: 13.w,
              fit: BoxFit.fill,
            ).marginOnly(top: 2.w),
            Text(
              '${widget.model.likes ?? 0}',
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ).marginOnly(left: 5.w, top: 5.w),
          ],
        ).onOpaqueTap(() {
          communityPraise(
              widget.model.dynamicId ?? 0, widget.model.isLike ?? false);
        }),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              AppImagePath.community_comment,
              width: 13.w,
              height: 13.w,
            ).marginOnly(top: 2.w),
            Text(
              Utils.numFmt(widget.model.commentNum ?? 0),
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ).marginOnly(left: 5.w, top: 5.w),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              AppImagePath.community_share,
              width: 13.w,
              height: 13.w,
            ).marginOnly(top: 3.w),
            Text(
              '分享',
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ).marginOnly(left: 5.w, top: 5.w),
          ],
        ).onOpaqueTap(() {
          Get.toShare();
        }),
        if(widget.model.tipEnable == true)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              AppImagePath.community_reward,
              width: 13.w,
              height: 13.w,
            ).marginOnly(top: 5.w),
            Text(
              '打赏',
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ).marginOnly(left: 5.w, top: 7.w),
          ],
        ).onOpaqueTap(() {
          RewardDialog(model: widget.model).show();
        }),
      ],
    );
  }
}
