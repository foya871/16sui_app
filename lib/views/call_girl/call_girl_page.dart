import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/grid_view/heighted_grid_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/call_girl/call_girl_controller.dart';
import 'package:years_old_16/views/call_girl/views/call_girl_cell.dart';

class CallGirlPage extends GetView<CallGirlController> {
  const CallGirlPage({super.key});

  Widget _buildFilterSection() {
    return Obx(() {
      return Column(
        spacing: 10.w,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 第一行：楼凤专区、类型选择和地区选择
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: _buildFilterRow(
                  null,
                  controller.typeOptions,
                  controller.selectedType.value,
                  (value) => controller.selectType(value),
                ),
              ),
              Row(
                spacing: 3.w,
                children: [
                  ImageView(
                    src: AppImagePath.home_ic_grey_location,
                    width: 14.w,
                    height: 14.w,
                  ),
                  TextView(
                    text: controller.selectedArea.value ?? '全国',
                    color: COLOR.color_8e8e93,
                    fontSize: 14.w,
                  ),
                ],
              ).paddingRight(10.w).onOpaqueTap(() async {
                final result = await Get.toNamed(Routes.selectCity);
                logger.i(result);
                if (result != null && result['name'] != null) {
                  controller.selectArea(result['name']);
                }
              }),
            ],
          ),

          // 展开的筛选选项
          if (controller.isFilterExpanded.value) ...[
            _buildMultiSelectFilterRow(
              "全部",
              controller.serviceOptions
                  .map((tag) => tag.tagName ?? '')
                  .toList(),
              controller.selectedServices,
              (value) => controller.selectService(value),
            ),
            _buildFilterRow(
              "全部/P",
              controller.priceOptions.map((range) => range.desc ?? '').toList(),
              controller.selectedPrice.value,
              (value) => controller.selectPrice(value),
            ),
            _buildFilterRow(
              "全部",
              controller.cupOptions,
              controller.selectedCup.value,
              (value) => controller.selectCup(value),
            ),
          ],

          // 排序方式
          Row(
            children: [
              Expanded(
                child: _buildFilterRow(
                  "全部",
                  controller.sortOptions,
                  controller.selectedSort.value,
                  (value) => controller.selectSort(value),
                ),
              ),
              Row(
                spacing: 5.w,
                children: [
                  ImageView(
                    src: controller.isFilterExpanded.value
                        ? AppImagePath.community_meet_dropdown_open
                        : AppImagePath.community_meet_dropdown_close,
                    width: 10.w,
                    height: 10.w,
                  ),
                  TextView(
                    text: controller.isFilterExpanded.value ? "收起" : "展开",
                    fontSize: 14.w,
                    color: COLOR.color_8e8e93,
                  )
                ],
              ).paddingRight(10.w).onOpaqueTap(() {
                controller.isFilterExpanded.value =
                    !controller.isFilterExpanded.value;
              }),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildFilterRow(
    String? title,
    List<String> options,
    String? selectedValue,
    Function(String?) onSelect,
  ) {
    final hasTitle = title != null;
    return SizedBox(
      height: 20.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: hasTitle ? options.length + 1 : options.length,
        separatorBuilder: (context, index) => 20.w.horizontalSpace,
        itemBuilder: (context, index) {
          if (hasTitle && index == 0) {
            return TextView(
              text: title,
              fontSize: 14.w,
              color: selectedValue == null
                  ? COLOR.color_1B1B1B
                  : COLOR.color_a0a0a0,
              fontWeight: FontWeight.w400,
            ).onOpaqueTap(() {
              onSelect(null);
            });
          }
          final option = hasTitle ? options[index - 1] : options[index];
          return TextView(
            text: option,
            fontSize: 14.w,
            color: selectedValue == option
                ? COLOR.color_1B1B1B
                : COLOR.color_a0a0a0,
            fontWeight: FontWeight.w400,
          ).onOpaqueTap(() {
            onSelect(option);
          });
        },
      ).paddingLeft(10.w),
    );
  }

  Widget _buildMultiSelectFilterRow(
    String? title,
    List<String> options,
    RxList<String> selectedValues,
    Function(String) onSelect,
  ) {
    final hasTitle = title != null;
    return SizedBox(
      height: 20.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: hasTitle ? options.length + 1 : options.length,
        separatorBuilder: (context, index) => 20.w.horizontalSpace,
        itemBuilder: (context, index) {
          if (hasTitle && index == 0) {
            return Obx(() {
              return TextView(
                text: title,
                fontSize: 14.w,
                color: selectedValues.isEmpty
                    ? COLOR.color_1B1B1B
                    : COLOR.color_a0a0a0,
                fontWeight: FontWeight.w400,
              ).onOpaqueTap(() {
                // 清空所有选择
                selectedValues.clear();
                controller.refreshController.callRefresh();
              });
            });
          }
          final option = hasTitle ? options[index - 1] : options[index];
          return Obx(() {
            return TextView(
              text: option,
              fontSize: 14.w,
              color: selectedValues.contains(option)
                  ? COLOR.color_1B1B1B
                  : COLOR.color_a0a0a0,
              fontWeight: FontWeight.w400,
            ).onOpaqueTap(() {
              onSelect(option);
            });
          });
        },
      ).paddingLeft(10.w),
    );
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
        title: const TextView(text: "外围楼凤"),
        actions: [
          EasyButton(
            "解锁",
            textStyle: TextStyle(
              fontSize: 15.w,
              color: Colors.black,
            ),
            onTap: () {
              Get.toNamed(Routes.unlockRecord);
            },
          )
        ],
      ),
      body: Column(
        children: [
          _buildFilterSection(),
          Expanded(
            child: Obx(() {
              return EasyRefresh(
                controller: controller.refreshController,
                onRefresh: () => controller.fetchGirlList(isRefresh: true),
                onLoad: () => controller.fetchGirlList(isRefresh: false),
                child: HeightedGridView(
                  scrollDirection: Axis.vertical,
                  crossAxisCount: 2,
                  rowMainAxisAlignment: MainAxisAlignment.center,
                  itemCount: controller.userList.length,
                  columnSpacing: 6.w,
                  noData: true,
                  itemBuilder: (ctx, i) {
                    return CallGirlCell(
                      user: controller.userList[i],
                    );
                  },
                  rowSepratorBuilder: (ctx, i) => 6.w.verticalSpace,
                ).paddingOnly(top: 10.w, left: 10.w, right: 10.w),
              );
            }),
          ),
        ],
      ),
    );
  }
}
