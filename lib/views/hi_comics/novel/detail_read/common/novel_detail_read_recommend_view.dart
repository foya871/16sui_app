import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../components/text_view.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/novel/novel_model.dart';
import '../../../../../utils/color.dart';
import '../../novel_item_view.dart';

class NovelDetailReadRecommend extends StatefulWidget {
  final int fictionId;
  final Function()? onClickBefore;

  const NovelDetailReadRecommend(
      {super.key, required this.fictionId, this.onClickBefore});

  @override
  State<NovelDetailReadRecommend> createState() =>
      _NovelDetailReadRecommendState();
}

class _NovelDetailReadRecommendState extends State<NovelDetailReadRecommend> {
  RxList<NovelModel> recommends = <NovelModel>[].obs; // 推荐小说列表
  /// 获取推荐小说列表
  getNovelRecommendations() {
    Api.getNovelRecommendations(fictionId: widget.fictionId).then((response) {
      recommends.addAll(response);
    });
  }

  @override
  void initState() {
    super.initState();
    getNovelRecommendations();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: '人气推荐',
          fontSize: 15.w,
          color: COLOR.black,
          fontWeight: FontWeight.w600,
        ),
        5.verticalSpace,
        Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: recommends.length,
              itemBuilder: (context, index) {
                return NovelItemView(
                  model: recommends[index],
                  onClickBefore: widget.onClickBefore,
                );
              },
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10.w,
                crossAxisSpacing: 5.w,
                childAspectRatio: 0.53,
              ),
            ))
      ],
    );
  }
}
