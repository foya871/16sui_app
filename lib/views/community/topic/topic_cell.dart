import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

class TopicCell extends StatelessWidget {
  const TopicCell({
    super.key,
    required this.model,
  });

  final CommunityTopicModel model;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: <Widget>[
        Container(
          width: double.infinity,
          height: 75.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: BorderRadius.circular(10.w),
          ),
          child: Row(
            children: <Widget>[
              ImageView(
                src: model.logo ?? '',
                width: 75.w,
                height: 75.w,
                borderRadius: BorderRadius.circular(10.w),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '#${model.name}',
                      style: TextStyle(
                        color: COLOR.color_1B1B1B,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: <Widget>[
                        Text(
                          '${Utils.numFmt(model.postNum ?? 0)}帖子',
                          style: TextStyle(
                            color: COLOR.color_a0a0a0,
                            fontSize: 13.w,
                          ),
                        ),
                        Text(
                          '${Utils.numFmt(model.watchNum ?? 0)}次浏览',
                          style: TextStyle(
                            color: COLOR.color_a0a0a0,
                            fontSize: 13.w,
                          ),
                        ).marginOnly(left: 15.w),
                      ],
                    ).marginOnly(top: 5.w),
                  ],
                ).marginOnly(left: 10.w),
              ),
            ],
          ),
        ),
        if (model.subscribe == false)
          Image.asset(
            AppImagePath.community_topic_join_in,
            width: 55.w,
            height: 27.w,
          ),
      ],
    ).marginOnly(left: 10.w, right: 15.w, bottom: 10.w).onOpaqueTap(() {
      Get.toTopicDetail(topic: model.name ?? '');
    });
  }
}
