import 'package:carousel_slider/carousel_slider.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/color.dart';
import '../../../utils/enum.dart';

class HomeVerticalSwiper extends StatefulWidget {
  final ValueCallback<int>? listener;
  const HomeVerticalSwiper({
    super.key,
    this.autoPlay = false,
    required this.data,
    this.listener,
  });

  final List<String> data;
  final bool autoPlay;

  @override
  State<HomeVerticalSwiper> createState() => HomeVerticalSwiperState();
}

class HomeVerticalSwiperState extends State<HomeVerticalSwiper> {
  Widget _buildItem(int index, String item) => Text.rich(
        maxLines: 1,
        overflow: TextOverflow.visible,
        TextSpan(
          children: [
            TextSpan(
              text: "  ${index + 1}  ",
              style: TextStyle(
                fontSize: 15.w,
                color: COLOR.color_F40302,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic,
              ),
            ),
            TextSpan(
              text: item,
              style: TextStyle(
                fontSize: 14.w,
                color: COLOR.color_8e8e93,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        scrollDirection: Axis.vertical,
        autoPlay: widget.autoPlay,
        autoPlayInterval: const Duration(seconds: 5),
        viewportFraction: 1.0,
        onPageChanged: (index, reason) {
          widget.listener?.call(index);
        },
      ),
      items: widget.data.mapIndexed(_buildItem).toList(),
    );
  }
}
