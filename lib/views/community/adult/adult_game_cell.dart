import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../generate/app_image_path.dart';
import '../../../model/adult/adult_game_list_item_model.dart';

//成人游戏
class AdultGameCell extends StatelessWidget {
  const AdultGameCell(
      {super.key, required this.model, this.isShowType = false});

  final AdultGameListItemModel model;

  final bool isShowType;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ImageView(
                width: width,
                src: model.coverPicture ?? "",
                height: 200.w,
                borderRadius: BorderRadius.circular(10.w),
              ),
              model.isLock ?? false
                  ? Container()
                  : Positioned(
                      top: 5.w,
                      left: 5.w,
                      child: Container(
                          height: 20.w,
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5.w),
                              color: Colors.white.withOpacity(0.5)),
                          child: Row(
                            children: [
                              ImageView(
                                src: AppImagePath.comics_gold_game,
                                height: 15.w,
                                width: 15.w,
                              ),
                              SizedBox(
                                width: 2.w,
                              ),
                              TextView(
                                text: "${model.priceGold}",
                                color: Colors.black,
                                fontSize: 12.w,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          )),
                    ),
              Positioned(
                right: 5.w,
                top: 5.w,
                child: Container(
                    height: 20.w,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.w),
                        color: const Color(0xff111316)),
                    child: Row(
                      children: [
                        TextView(
                          text: getHostTypeString(model.hostType),
                          color: Colors.white,
                          fontSize: 12.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    )),
              ),
            ],
          ),
          5.verticalSpace,
          TextView(
            fontSize: 13.w,
            text: model.gameName ?? "",
            overflow: TextOverflow.ellipsis,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          3.verticalSpace,
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    ).onOpaqueTap(() {
      Get.toGameDetail(model.gameId ?? 0);
    });
  }
}

String getHostTypeString(List<num>? hostType) {
  if (hostType == null || hostType.isEmpty) return '';

  final Map<int, String> typeMap = {
    1: '安卓',
    2: 'PC',
    3: 'IOS',
  };
  return hostType
      .whereType<int>()
      .map((type) => typeMap[type] ?? '')
      .where((str) => str.isNotEmpty)
      .join('/');
}
