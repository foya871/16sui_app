import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_info_model.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/views/application_activity/application_child_controller.dart';
import '../../model/application/application_partner_child_model.dart';

class ApplicationChildView extends StatefulWidget {
  final int tabIndex;
  final int classifyId;

  ApplicationChildView({
    super.key,
    required this.tabIndex,
    required this.classifyId,
  });

  @override
  State<ApplicationChildView> createState() => _ApplicationChildViewState();
}

class _ApplicationChildViewState extends State<ApplicationChildView> {
  List<AdInfoModel> _list = [];

  @override
  void initState() {
    final ads = adHelper.ads;
    _list = ads
        .where((e) =>
            e.adPlace == AdApiType.NAV_ICON.name &&
            (e.stations != null &&
                e.stations!
                    .any((station) => station.stationId == widget.classifyId)))
        .toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // controller = Get.put(ApplicationChildPageController(tabIndex, classifyId),
    //     tag: "$classifyId");

    //分页
    return _buildBody();
  }

  Widget _buildBody() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      itemCount: _list.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 15.w,
        crossAxisSpacing: 25.w,
        childAspectRatio: 67 / 92,
      ),
      itemBuilder: (context, index) => _buildItemView(_list[index], 67.w, 92.w),
    );
  }

  _buildItemView(AdInfoModel item, double width, double height) {
    return AppBgView(
      onTap: () => kAdjump(item),
      width: width,
      height: height,
      radius: 10.w,
      child: Column(
        children: [
          ImageView(
            src: item.adImage ?? "",
            height: 67.w,
            width: 67.w,
            borderRadius: BorderRadius.circular(10.r),
          ),
          5.verticalSpace,
          TextView(
            text: item.name ?? "",
            color: Colors.black,
            fontSize: 14.w,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }
}
