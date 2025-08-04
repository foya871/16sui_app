import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/color.dart';

class ActivityVerticalSwiper extends StatelessWidget {
  const ActivityVerticalSwiper({
    super.key,
    required this.list,
  });

  final List<String> list;

  Widget _buildItem(String item) => Align(
        alignment: Alignment.centerLeft,
        child: Text(
          item,
          style: TextStyle(
            fontSize: 11.w,
            color: COLOR.white,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        scrollDirection: Axis.vertical,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        viewportFraction: 1.0,
      ),
      items: list.map(_buildItem).toList(),
    );
  }
}
