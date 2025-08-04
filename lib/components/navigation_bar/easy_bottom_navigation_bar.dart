/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-10 19:22:33
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-02-18 14:52:39
 * @FilePath: /years_old_16/lib/components/navigation_bar/easy_bottom_navigation_bar.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:years_old_16/utils/color.dart';

import '../../assets/styles.dart';

class EasyBottomNavigationBar extends BottomNavigationBar {
  EasyBottomNavigationBar.common({
    super.key,
    required super.items,
    required super.currentIndex,
    required super.onTap,
    bool showLabels = true,
  }) : super(
          showSelectedLabels: showLabels,
          showUnselectedLabels: showLabels,
          elevation: 0,
          backgroundColor: COLOR.white,
          unselectedItemColor: COLOR.hexColor("#75787f"),
          selectedItemColor: COLOR.themeSelectedColor,
          selectedLabelStyle: TextStyle(
              fontSize: Styles.fontSize.xs, fontWeight: FontWeight.w500),
          unselectedLabelStyle: TextStyle(
              fontSize: Styles.fontSize.xs, fontWeight: FontWeight.w500),
          type: BottomNavigationBarType.fixed,
        );
}
