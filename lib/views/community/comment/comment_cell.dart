import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

class CommentCell extends StatefulWidget {
  const CommentCell({
    super.key,
    required this.model,
    required this.isDetail,
  });

  final CommentDynamicModel model;
  final bool isDetail;

  @override
  State createState() => _CommentCellState();
}

class _CommentCellState extends State<CommentCell> {
  var creator = CreatorModel.fromJson({});
  var pictures = <String>[];

  @override
  Widget build(BuildContext context) {
    if (widget.model.creator != null) {
      creator = widget.model.creator!;
    }

    var age = creator.ageInt;

    var type = 0;
    if (widget.isDetail) {
      type = widget.model.contentMark ?? 0;
    } else {
      type = widget.model.type ?? 0;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              creator.logo ?? '',
              size: 40.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      creator.nickName ?? '',
                      style: TextStyle(
                        color: (widget.isDetail == true &&
                                (widget.model.officialComment == true ||
                                    widget.model.adComment == true))
                            ? COLOR.color_63d2ff
                            : COLOR.color_111316,
                        fontSize: 15.w,
                      ),
                    ),
                    Container(
                      width: 35.w,
                      height: 15.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_10fc61d9,
                        borderRadius: BorderRadius.circular(12.w),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Image.asset(
                              creator.gender == 1
                                  ? AppImagePath.community_female
                                  : AppImagePath.community_male,
                              width: 8.w,
                              height: 8.w,
                            ),
                            Text(
                              '$age',
                              style: TextStyle(
                                color: creator.gender == 1
                                    ? COLOR.color_fc61d9
                                    : COLOR.color_63d2ff,
                                fontSize: 10.w,
                                fontWeight: FontWeight.w600,
                              ),
                            ).marginOnly(left: 5.w),
                          ],
                        ),
                      ),
                    ).marginOnly(left: 5.w),
                    if (type == 1)
                      Image.asset(
                        AppImagePath.community_great_comment,
                        width: 27.w,
                        height: 16.w,
                      ).marginOnly(left: 5.w),
                    if (type == 2)
                      Image.asset(
                        AppImagePath.community_author,
                        width: 27.w,
                        height: 16.w,
                      ).marginOnly(left: 5.w),
                  ],
                ),
                if (widget.model.createdAt != null &&
                    widget.model.createdAt!.isNotEmpty)
                  Text(
                    Utils.dateAgo(widget.model.createdAt ?? ''),
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 12.w,
                    ),
                  ),
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        Text(
          widget.model.content ?? '',
          style: TextStyle(
            color: (widget.isDetail == true &&
                    (widget.model.officialComment == true ||
                        widget.model.adComment == true))
                ? COLOR.color_2853ff
                : COLOR.black,
            fontSize: 13.w,
            height: 1.5,
          ),
        ).marginOnly(left: 44.w, top: 5.w),
      ],
    ).marginOnly(left: 15.w, right: 15.w, bottom: 15.w).onOpaqueTap(() {
      if (widget.model.officialComment == true) {
        jumpExternalURL(widget.model.jumpUrl ?? "");
      } else if (widget.model.adComment == true) {
        jumpExternalURL(widget.model.jumpUrl ?? "", adId: widget.model.adId);
      }
    });
  }
}
