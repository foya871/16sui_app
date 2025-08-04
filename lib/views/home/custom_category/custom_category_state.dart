import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/model/classify/classify_models.dart';

class CustomCategoryState {
  CustomCategoryState() {
    ///Initialize variables
  }


  var myTagsWidget = RxList<Widget>.empty(growable: true);
  var myTags = List<ClassifyModel>.empty(growable: true);

  var allTags = RxList<ClassifyModel>.empty(growable: true);
  ///启用拖动换位
  var enableReorder = false.obs;
  ///右上角按钮
  var rightBtn = "编辑".obs;

}
