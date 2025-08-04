/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-21 20:56:40
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-21 23:51:27
 * @FilePath: /dou_yin_jie_mi_app/lib/views/same_city/select_city/select_city_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:collection/collection.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/meet/region_list_model.dart';

class SelectCityController extends GetxController {
  var listHot = <ListHot>[].obs;
  var listRegion = <ListRegion>[].obs;

  var citys = <String, List<ListRegion>>{}.obs;
  var isSearching = false.obs;

  TextEditingController textEditingController = TextEditingController();

  fetchRegions() async {
    final region = await Api.fetchRegionList();
    if (region != null) {
      listHot.value = region.listHot;
      listRegion.value = region.listRegion;
      citys.value = groupCities(listRegion);
    }
  }

  filterBySearchKeyword(String keyword) {
    if (keyword.isEmpty) {
      isSearching.value = false;
      citys.value = groupCities(listRegion);
    } else {
      isSearching.value = true;
      final filtered = listRegion.where((item) {
        return item.name.contains(keyword);
      }).toList();
      citys.value = groupCities(filtered);
    }
  }

  // 按首字母分组
  Map<String, List<ListRegion>> groupCities(List<ListRegion> cities) {
    Map<String, List<ListRegion>> groupedCities = {};
    final sorted =
        cities.sorted(((a, b) => a.pinyin[0].compareTo(b.pinyin[0])));
    for (var city in sorted) {
      String initial = city.pinyin[0].toUpperCase();
      if (!groupedCities.containsKey(initial)) {
        groupedCities[initial] = [];
      }
      groupedCities[initial]!.add(city);
    }
    return groupedCities;
  }

  @override
  void onInit() {
    super.onInit();

    fetchRegions();
  }
}
