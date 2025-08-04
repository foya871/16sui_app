import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/topic/topic_detail_page_controller.dart';

class CommunityTitleCell extends StatelessWidget {
  const CommunityTitleCell({
    super.key,
    required this.model,
    this.imageColor,
  });

  final CommunityModel model;
  final bool? imageColor;

  Future action() async {
    ///活动 配置了地址
    final isActivity = model.jumpUrl?.isNotEmpty == true;
    if (isActivity) {
      jumpExternalURL(model.jumpUrl ?? '');
      return;
    }
    Get.toCommunityDetail(
      dynamicId: model.dynamicId ?? 0,
      communityList: [],
      postList: [],
    );
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          if (model.topicNames != null && model.topicNames!.isNotEmpty)
            ...model.topicNames!.map((e) => TextSpan(
              text: '#$e ',
              style: TextStyle(
                color: COLOR.color_63d2ff,
                fontSize: 13.w,
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  var topic = e ?? '';
                  try {
                    final controller = Get.find<TopicDetailPageController>();
                    controller.refreshWithNewTopic(topic);
                  } catch (e){
                    Get.toTopicDetail(topic: topic);
                  }
                },
            )),
          TextSpan(
            text: model.title ?? '',
            style: TextStyle(
              color:
              imageColor == true ?
              COLOR.white
              : COLOR.black,
              fontSize: 13.w,
              height: 1.5,
            ),
          ),
        ],
      ),
    ).onOpaqueTap((){
      action();
    });
  }
}
