import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/event_bus/events/events.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../event_bus/event_bus.dart';
import '../../../http/api/api.dart';
import '../../../model/classify/classify_models.dart';
import '../../../utils/color.dart';
import 'custom_category_state.dart';

class CustomCategoryLogic extends GetxController {
  final CustomCategoryState state = CustomCategoryState();

  var allList = RxList<ClassifyModel>.empty(growable: true);
  var myList = RxList<ClassifyModel>.empty(growable: true);

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  void loadData() async {
    final all = await Api.fetchAllClassifyList(
      sign: 1,
      type: 1,
    );
    final my = await Api.fetchMyClassifyList();
    all?.removeWhere((v) =>
        my?.firstWhereOrNull((e) => e.classifyTitle == v.classifyTitle) !=
        null);
    state.allTags.assignAll(all ?? []);
    state.myTagsWidget
        .assignAll(my?.map((e) => buildTagItem(e, false)).toList() ?? []);
    state.myTags.assignAll(my ?? []);
  }

  void saveSet() {
    if (state.myTags.isEmpty) {
      return;
    }
    Api.saveCustomClassify(state.myTags).then((result) {
      showToast('已保存');
      EventBusInst.fire(EditClassifyEvent());
    });
  }

  Widget buildTagItem(ClassifyModel v, bool hot) {
    Widget? widget;
    widget = Stack(
      children: [
        Obx(() {
          return Container(
            decoration: BoxDecoration(
              color: COLOR.color_f3f5f8,
              borderRadius: BorderRadius.circular(5.r),
              border: state.enableReorder.value && hot
                  ? Border.all(color: COLOR.black)
                  : null,
            ),
            width: 80.w,
            height: 35.h,
            alignment: Alignment.center,
            child: Text(
              v.classifyTitle ?? '',
              style: TextStyle(
                  fontSize: 13.w,
                  color: COLOR.color_111316,
                  fontWeight: FontWeight.w500),
            ),
          ).onOpaqueTap(() {
            if (hot) {
              state.allTags.remove(v);
              state.myTagsWidget.add(buildTagItem(v, false));
              state.myTags.add(v);
            }
          });
        }),
        if (!hot)
          Positioned(
            right: 0,
            child: Obx(() {
              return Visibility(
                visible: state.enableReorder.value,
                child: Icon(
                  Icons.close,
                  size: 15.r,
                  color: COLOR.black,
                ).onTap(() {
                  state.myTagsWidget.remove(widget);
                  state.myTags.remove(v);
                  state.allTags.add(v);
                }),
              );
            }),
          ),
        if (hot)
          Positioned(
            right: 0,
            child: Obx(() {
              return Visibility(
                visible: state.enableReorder.value,
                child: Icon(
                  Icons.add,
                  size: 15.r,
                  color: COLOR.black,
                ).onTap(() {
                  state.allTags.remove(v);
                  state.myTagsWidget.add(buildTagItem(v, false));
                  state.myTags.add(v);
                }),
              );
            }),
          ),
      ],
    );
    return widget;
  }
}
