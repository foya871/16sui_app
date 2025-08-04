/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 19:18:58
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-03 10:32:51
 * @FilePath: /16sui_app/lib/components/ad_banner/ad_banner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/ad_jump.dart';

import '../../assets/styles.dart';

class AdBanner extends StatefulWidget {
  final AdApiType adress;
  final double? height;
  final EdgeInsets? margin;

  const AdBanner(
      {super.key, required this.adress, this.height = 160, this.margin});

  const AdBanner.index({super.key, this.height = 160, this.margin})
      : adress = AdApiType.TOP_BANNER;

  @override
  State<AdBanner> createState() => _AdBannerState();
}

class _AdBannerState extends State<AdBanner> {
  ValueNotifier<int> idx = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final ads = AdUtils().getAdLoadInOrder(widget.adress);

    if (ads.isEmpty) return const SizedBox.shrink();
    return Stack(
      alignment: AlignmentDirectional.center,
      children: [
        Container(
          decoration: BoxDecoration(borderRadius: Styles.borderRadius.m_10),
          margin: widget.margin,
          clipBehavior: Clip.hardEdge,
          child: CarouselSlider.builder(
            itemCount: ads.length,
            itemBuilder: (context, index, pageViewIndex) {
              return SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: GestureDetector(
                  onTap: () {
                    kAdjump(ads[index]);
                  },
                  child: ImageView(
                    src: ads[index].adImage ?? '',
                    fit: BoxFit.fill,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 1,
              aspectRatio: (332 / (widget.height ?? 160)),
              onPageChanged: (index, reason) {
                idx.value = index;
              },
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 10.w,
          child: ValueListenableBuilder<int>(
              valueListenable: idx,
              builder: (context, value, _) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: ads.asMap().entries.map((entry) {
                    return Container(
                      width: 6.w,
                      height: 6.w,
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: idx.value == entry.key
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                    );
                  }).toList(),
                );
              }),
        ),
      ],
    );
  }

  @override
  void dispose() {
    idx.dispose();
    super.dispose();
  }
}
