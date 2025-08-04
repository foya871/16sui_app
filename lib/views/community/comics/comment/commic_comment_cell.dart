import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/model/comment/comic_comment_dynamic_model.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

class CommentCell extends StatefulWidget {
  const CommentCell({
    super.key,
    required this.model,
    required this.nickName,
  });

  final CommicCommentDynamicModel model;
  final String nickName;

  @override
  State createState() => _CommentCellState();
}

class _CommentCellState extends State<CommentCell> {
  @override
  Widget build(BuildContext context) {
    var vipType = widget.model.vipType ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.model.logo ?? '',
              size: 35.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.model.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.color_9B9B9B,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Text(
                  Utils.dateAgo(widget.model.createdAt ?? ''),
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 11.w,
                  ),
                )
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        if (widget.model.img != null && widget.model.img != '')
          ImageView(
            src: widget.model.img ?? '',
            width: 150.w,
            height: 85.w,
            borderRadius: BorderRadius.circular(5.w),
          ).marginOnly(left: 40.w, top: 5.w).onOpaqueTap(() {
            var pictures = <String>[];
            pictures.add(widget.model.img ?? '');
            Get.toImageViewer(pictures);
          }),
        Text(
          widget.model.content ?? '',
          style: TextStyle(
            color: COLOR.black,
            fontSize: 12.w,
            height: 1.5,
          ),
        ).marginOnly(left: 40.w, top: 5.w),
      ],
    ).marginOnly(left: 10.w, right: 10.w, bottom: 10.w);
  }
}
