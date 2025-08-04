import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reorderables/reorderables.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/widget_utils.dart';

import 'custom_category_logic.dart';
import 'custom_category_state.dart';

class CustomCategoryPage extends StatefulWidget {
  const CustomCategoryPage({Key? key}) : super(key: key);

  @override
  State<CustomCategoryPage> createState() => _CustomCategoryPageState();
}

class _CustomCategoryPageState extends State<CustomCategoryPage> {
  final CustomCategoryLogic logic = Get.put(CustomCategoryLogic());
  final CustomCategoryState state = Get.find<CustomCategoryLogic>().state;

  @override
  void initState() {
    // state.myTags.assignAll(List.filled(20, "fill")
    //     .asMap()
    //     .entries
    //     .map((v) => buildTagItem("${v.value}-${v.key}", false))
    //     .toList());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<CustomCategoryLogic>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.buildAppBar("自定义分类", actions: [
        Obx(() {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              state.rightBtn.value,
              style: TextStyle(fontSize: 14.w, color: COLOR.black),
            ),
          ).onTap(() {
            if(state.enableReorder.value){
              logic.saveSet();
            }
            state.rightBtn.value = state.enableReorder.value ? "编辑" : "保存";
            state.enableReorder.value = !state.enableReorder.value;
          });
        }),
      ]),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
              child: Row(
                children: [
                  Text(
                    "我的分类",
                    style: TextStyle(
                        fontSize: 15.w,
                        color: COLOR.black,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Text(
                    "拖动可调整位置与排序",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_959595),
                  ),
                ],
              ),
            ),
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.symmetric(horizontal: 15.w,),
              child: Obx(() {
                return ReorderableWrap(
                  spacing: 8.r,
                  runSpacing: 8.r,
                  enableReorder: state.enableReorder.value,
                  onReorder: (int oldIndex, int newIndex) {
                    var child = state.myTags.removeAt(oldIndex);
                    state.myTags.insert(newIndex, child);
                  },
                  children: state.myTagsWidget.value,
                );
              }),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
              child: Row(
                children: [
                  Text(
                    "热门分类",
                    style: TextStyle(
                        fontSize: 15.w,
                        color: COLOR.black,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Text(
                    "添加喜欢的分类到首页",
                    style: TextStyle(fontSize: 13.w, color: COLOR.color_959595),
                  ),
                ],
              ),
            ),
            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.symmetric(horizontal: 15.w,),
              child: Obx(() {
                if (state.allTags.isEmpty) return NoData();
                return Wrap(
                  spacing: 8.r,
                  runSpacing: 8.r,
                  children: state.allTags.map((e)=> logic.buildTagItem(e, true)).toList(),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }




}
