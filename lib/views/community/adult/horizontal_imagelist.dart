import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/image_view.dart';

class HorizontalImageList extends StatelessWidget {
  final List<String> imageUrls;

  const HorizontalImageList({
    Key? key,
    required this.imageUrls,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (imageUrls.isEmpty) {
      return const Center(
        child: Text(
          '没有可显示的图片',
          style: TextStyle(color: Colors.white70),
        ),
      );
    }

    return SizedBox(
      height: 90.0, // 设置列表的高度，与图片高度一致
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // 设置为横向滚动
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          // 构建完整的图片 URL
          final String fullImageUrl = imageUrls[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0), // 图片之间的间隔
            child: // 圆角半径
                ImageView(
              borderRadius: BorderRadius.circular(5.w),
              src: fullImageUrl,
              width: 160.0.w,
              // 图片宽度
              height: 90.0.h,
              // 图片高度
              fit: BoxFit.cover, // 填充模式
            ),
          ).onOpaqueTap(() {
            Get.toImageViewer(imageUrls);
          });
        },
      ),
    );
  }
}
