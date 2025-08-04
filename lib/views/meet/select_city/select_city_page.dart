/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-21 20:57:01
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-22 15:13:12
 * @FilePath: /dou_yin_jie_mi_app/lib/views/same_city/select_city/select_city_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/meet/select_city/select_city_controller.dart';

class SelectCityPage extends GetView<SelectCityController> {
  const SelectCityPage({super.key});

  Widget _buildSearchView() {
    return AppBgView(
      height: 38.w,
      radius: 5.w,
      backgroundColor: COLOR.color_111316.withValues(alpha: 0.2),
      child: Row(
        children: [
          18.horizontalSpace,
          Image.asset(
            AppImagePath.community_search,
            width: 16.w,
            height: 16.w,
          ),
          15.horizontalSpace,
          Expanded(
              child: TextField(
            style: TextStyle(color: COLOR.color_111316, fontSize: 14.w),
            controller: controller.textEditingController,
            onChanged: (text) {
              controller.filterBySearchKeyword(text);
            },
            decoration: InputDecoration(
              isCollapsed: true,
              hintText: "输入城市名称或拼音查询",
              hintStyle: TextStyle(color: COLOR.color_898A8E, fontSize: 14.w),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ))
        ],
      ),
    );
  }

  Widget _buildHotListView() {
    return Obx(() => Wrap(
          alignment: WrapAlignment.center,
          spacing: 7.w,
          runSpacing: 7.w,
          children: controller.listHot.map((city) {
            return AppBgView(
              width: 106.w,
              height: 36.w,
              radius: 4.w,
              backgroundColor: COLOR.color_111316.withValues(alpha: 0.2),
              child: TextView(
                text: city.name,
                fontSize: 14,
                color: COLOR.color_111316,
                fontWeight: FontWeight.w500,
              ),
            ).onOpaqueTap(() {
              final returnMap = {
                'name': city.name,
                'code': city.code,
              };
              Get.back(result: returnMap);
            });
          }).toList(),
        ));
  }

  Widget _buildSectionTitlesView() {
    var letters =
        List.generate(26, (i) => String.fromCharCode('A'.runes.first + i));
    letters.insert(0, "#");
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ...letters.map((l) {
          return SizedBox(
            height: 16.w,
            child: TextView(
              text: l,
              color: COLOR.color_999999,
              fontSize: 14.w,
            ),
          );
        })
      ],
    ).paddingBottom(Get.mediaQuery.padding.bottom);
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      color: COLOR.color_111316.withValues(alpha: 0.2),
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      alignment: Alignment.centerLeft,
      child: TextView(
          text: title,
          fontSize: 16,
          color: COLOR.color_111316,
          fontWeight: FontWeight.w500),
    );
  }

  Widget _buildCell(String content) {
    return Obx(() => Container(
        height: 60.w,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.only(left: 16.w),
        child: TextView(
            text: content,
            fontSize: 16,
            color: controller.isSearching.value
                ? COLOR.color_111316
                : COLOR.color_111316)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.black,
            ),
            onPressed: () => Get.back(),
          ),
          title: const TextView(text: "选择城市"),
        ),
        body: Obx(() => Stack(
              alignment: Alignment.bottomRight,
              children: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _buildSearchView()
                          .padding(EdgeInsets.only(left: 16.w, right: 14.w)),
                    ),
                    SliverToBoxAdapter(
                      child: 20.verticalSpace,
                    ),
                    SliverToBoxAdapter(
                      child: const TextView(
                        text: "热门城市",
                        fontSize: 16,
                        color: COLOR.color_111316,
                        fontWeight: FontWeight.w500,
                      ).padding(EdgeInsets.only(left: 14.w, bottom: 10.w)),
                    ),
                    SliverToBoxAdapter(
                      child: _buildHotListView().paddingHorizontal(14.w),
                    ),
                    SliverToBoxAdapter(
                      child: 20.verticalSpace,
                    ),
                    ...controller.citys.entries
                        .where((entry) => entry.value.isNotEmpty)
                        .map((city) {
                      return SliverMainAxisGroup(
                        slivers: [
                          SliverPersistentHeader(
                            pinned: true,
                            delegate: _StickyHeaderDelegate(
                              height: 40,
                              child: _buildSectionTitle(city.key),
                            ),
                          ),
                          // 城市列表
                          SliverList.builder(
                            itemCount: city.value.length,
                            itemBuilder: (context, index) {
                              return _buildCell(city.value[index].name)
                                  .onOpaqueTap(() {
                                final returnMap = {
                                  'name': city.value[index].name,
                                  'code': city.value[index].code,
                                };
                                Get.back(result: returnMap);
                              });
                            },
                          )
                        ],
                      );
                    })
                  ],
                ),
                _buildSectionTitlesView(),
              ],
            )));
  }
}

// 自定义悬浮标题代理
class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  _StickyHeaderDelegate({required this.height, required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(height: height, child: child);
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
    return oldDelegate.child != child || oldDelegate.height != height;
  }
}
