import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../ad/ad_enum.dart';
import '../ad/ad_utils.dart';

class UniversalBanner extends StatefulWidget {
  final AdApiType adress;
  final double? height;
  final EdgeInsets? margin;

  const UniversalBanner(
      {super.key, required this.adress, this.height = 80, this.margin});

  @override
  State<UniversalBanner> createState() => _UniversalBannerState();
}

class _UniversalBannerState extends State<UniversalBanner> {
  ValueNotifier<int> idx = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final ads = AdUtils().getAdLoadInOrder(widget.adress);
    return ads.isEmpty
        ? const SizedBox.shrink()
        : Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4.w)),
            clipBehavior: Clip.hardEdge,
            margin: widget.margin,
            child: Stack(
              children: [
                CarouselSlider.builder(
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
                    aspectRatio: (340 / (widget.height ?? 80)),
                    onPageChanged: (index, reason) {
                      idx.value = index;
                    },
                  ),
                ),
                Positioned(
                    right: 8.w,
                    bottom: 4.w,
                    child: Container(
                      decoration: BoxDecoration(
                          color: const Color.fromRGBO(0, 0, 0, 0.5),
                          borderRadius: BorderRadius.circular(3.w)),
                      padding: EdgeInsets.only(right: 2.w, left: 3.w),
                      child: Text(
                        '广告',
                        style: TextStyle(color: Colors.white, fontSize: 10.w),
                      ),
                    )),
                Positioned(
                  bottom: 5.w,
                  child: ValueListenableBuilder<int>(
                      valueListenable: idx,
                      builder: (context, value, child) {
                        return Container(
                            alignment: Alignment.center,
                            width: 340.w,
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                    ads.length,
                                    (index) => Container(
                                          margin: EdgeInsets.only(right: 4.w),
                                          decoration: BoxDecoration(
                                              color: idx.value == index
                                                  ? Colors.white
                                                  : const Color.fromRGBO(
                                                      0, 0, 0, 0.3),
                                              borderRadius:
                                                  BorderRadius.circular(3.5.w)),
                                          width: 7.w,
                                          height: 7.w,
                                        ))));
                      }),
                )
              ],
            ),
          );
  }

  @override
  void dispose() {
    idx.dispose();
    super.dispose();
  }
}
