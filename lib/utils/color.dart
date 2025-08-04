// ignore_for_file: constant_identifier_names, non_constant_identifier_names

/*
 * @Author: wangdazhuang
 * @Date: 2024-07-16 14:09:53
 * @LastEditTime: 2025-06-27 09:57:55
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/utils/color.dart
 */
import 'dart:math';

// import 'dart:ui';

import 'package:flutter/material.dart';

class COLOR {
  COLOR._();

  /// 4位 COLOR.hexColor("#999")
  /// 7位 COLOR.hexCOlor('#2e233e')
  static Color hexColor(String hexString) {
    final buffer = StringBuffer();
    //#fff
    bool isFour = hexString.length == 4;
    if (hexString.length == 6 || hexString.length == 7 || isFour) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));
    if (isFour) {
      buffer.write(hexString.substring(1));
    }
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  ///随机颜色
  static Color randomColor() {
    return Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
        Random().nextInt(256), 1.0);
  }

  static const playerThemColor = white;
  static const themeSelectedColor = color_63d2ff;
  static const themColor = color_F8F8F9;
  static const primaryText = Colors.white;
  static const backButton = Colors.white;
  static const scaffoldBg = color_F8F8F9;
  static const loading = color_63d2ff;

  static const white = Colors.white;
  static const black = Colors.black;
  static const transparent = Colors.transparent;
  static const color_63d2ff = Color(0xff63d2ff);
  static const color_F8F8F9 = Color(0xffF8F8F9);

  static const color_FF6699 = Color(0xffFF6699);
  static const color_D8201D = Color(0xffD8201D);
  static const color_333333 = Color(0xff333333);
  static const color_666666 = Color(0xff666666);
  static const color_999999 = Color(0xff999999);
  static const color_F5F5F5 = Color(0xffF5F5F5);
  static const color_DD001B = Color(0xffDD001B);
  static const color_F0F0F0 = Color(0xffF0F0F0);
  static const color_48382C = Color(0xff48382C);
  static const color_FAF5DF = Color(0xffFAF5DF);
  static const color_F52443 = Color(0xffF52443);
  static const color_D7D8D9 = Color(0xffD7D8D9);
  static const color_FFE5E5 = Color(0xffFFE5E5);
  static const color_FF4340 = Color(0xffFF4340);
  static const color_FF4a78 = Color(0xffFF4a78);
  static const color_A4A4B2 = Color(0xffA4A4B2);
  static const color_EFEFEF = Color(0xffEFEFEF);
  static const color_FFDAD9 = Color(0xffFFDAD9);
  static const color_FF0000 = Color(0xffFF0000);
  static const color_FFB5B5 = Color(0xffFFB5B5);
  static const color_D5D5D5 = Color(0xffD5D5D5);
  static const color_DC143C = Color(0xffDC143C);
  static const color_F40302 = Color(0xffF40302);
  static const color_4490F8 = Color(0xff4490F8);
  static const color_F3F4F5 = Color(0xffF3F4F5);
  static const color_1D1D1D = Color(0xff1D1D1D);
  static const color_111 = Color(0xff111111);
  static const color_423765 = Color(0xff423765);
  static const color_ff7349 = Color(0xffff7349);
  static const color_ffab49 = Color(0xffffab49);

  static const color_898A8E = Color(0xff898A8E);
  static const color_B940FF = Color(0xffB940FF);
  static const color_B93FFF = Color(0xffB93FFF);
  static const color_9B9B9B = Color(0xff9B9B9B);
  static const color_B9B9B9 = Color(0xffB9B9B9);
  static const color_E5E5E5 = Color(0xffE5E5E5);
  static const color_F6C246 = Color(0xffF6C246);
  static const color_B5B5B5 = Color(0xffB5B5B5);
  static const color_FABD95 = Color(0xffFABD95);
  static const color_14151D = Color(0xff14151D);
  static const color_F0D94C = Color(0xffF0D94C);
  static const color_DDDDDD = Color(0xffDDDDDD);
  static const color_8D9198 = Color(0xff8D9198);
  static const color_DB3056 = Color(0xffDB3056);
  static const color_B65E04 = Color(0xffB65E04);
  static const color_BA226E = Color(0xffBA226E);
  static const color_FABC8A = Color(0xffFABC8A);
  static const color_EBEBEB = Color(0xffEBEBEB);
  static const color_8B8B98 = Color(0xff8B8B98);
  static const color_FFF1F2 = Color(0xffFFF1F2);
  static const color_F22F40 = Color(0xffF22F40);
  static const color_FEFEFE = Color(0xffFEFEFE);
  static const color_AFAFAF = Color(0xffAFAFAF);
  static const color_FE0303 = Color(0xffFE0303);
  static const color_AEAFB5 = Color(0xffAEAFB5);
  static const color_151515 = Color(0xff151515);
  static const color_808080 = Color(0xff808080);
  static const color_8F8F8F = Color(0xff8F8F8F);
  static const color_E9EFFC = Color(0xffE9EFFC);
  static const color_E7E7E7 = Color(0xffE7E7E7);
  static const color_2D2D2D = Color(0xff2D2D2D);
  static const color_1F1F1F = Color(0xff1F1F1F);
  static const color_181818 = Color(0xff181818);
  static const color_CFCFCF = Color(0xffCFCFCF);
  static const color_2C2C2C = Color(0xff2C2C2C);
  static const color_FF5C5C = Color(0xffFF5C5C);
  static const color_FF5701 = Color(0xffFF5701);
  static const color_393939 = Color(0xff393939);
  static const color_292A31 = Color(0xff292A31);
  static const color_2B2B2B = Color(0xff2B2B2B);
  static const color_959595 = Color(0xff959595);
  static const color_1B1B1B = Color(0xff1B1B1B);
  static const color_222222 = Color(0xff222222);
  static const color_9C9AA9 = Color(0xff9C9AA9);
  static const color_1E1E1E = Color(0xff1E1E1E);
  static const color_7FFCCD = Color(0xff7FFCCD);
  static const color_F2BF62 = Color(0xffF2BF62);
  static const color_292929 = Color(0xff292929);
  static const color_CD73FB = Color(0xffCD73FB);
  static const color_60262736 = Color(0x60262736);
  static const color_FEE041 = Color(0xffFEE041);
  static const color_EEEEEE = Color(0xffEEEEEE);
  static const color_FEF100 = Color(0xffFEF100);
  static const color_DBDBDB = Color(0xffDBDBDB);
  static const color_232323 = Color(0xff232323);
  static const color_B0B0B0 = Color(0xffB0B0B0);
  static const color_E77F36 = Color(0xffE77F36);
  static const color_343434 = Color(0xff343434);
  static const color_F43670 = Color(0xffF43670);
  static const color_D2D2D2 = Color(0xffD2D2D2);
  static const color_E9E9E9 = Color(0xffE9E9E9);
  static const color_212121 = Color(0xff212121);
  static const color_212326 = Color(0xff212326);
  static const color_ffe763 = Color(0xffffe763);
  static const color_161616 = Color(0xff161616);
  static const color_160329 = Color(0xff160329);
  static const color_3B3B3B = Color(0xff3B3B3B);
  static const color_8d5527 = Color(0xff8d5527);
  static const color_A1A1A1 = Color(0xffA1A1A1);
  static const color_252525 = Color(0xff252525);
  static const color_F3C5A7 = Color(0xfff3c5a7);
  static const color_ffecf1 = Color(0xffffecf1);
  static const color_E6E6E6 = Color(0xffE6E6E6);
  static const color_676C73 = Color(0xff676C73);
  static const color_53575E = Color(0xff53575E);
  static const color_A6ABB1 = Color(0xffA6ABB1);
  static const color_ADB2B7 = Color(0xffADB2B7);
  static const color_030303 = Color(0xff030303);
  static const color_18191c = Color(0xff18191c);
  static const color_676c73 = Color(0xff676c73);
  static const color_8e8e93 = Color(0xff8e8e93);
  static const color_111316 = Color(0xff111316);
  static const color_352c6d = Color(0xff352c6d);
  static const color_f3f5f8 = color_ECECEE;
  static const color_ECECEE = Color(0xFFECECEE);
  static const color_f5f7f8 = Color(0xfff3f5f8);
  static const color_9f9f9f = Color(0xff9f9f9f);
  static const color_cecece = Color(0xffcecece);
  static const color_FFCC02 = Color(0xffFFCC02);
  static const color_08b4fd = Color(0xff08b4fd);
  static const color_6bcc01 = Color(0xff6bcc01);
  static const color_10fc61d9 = Color(0x1A63D2FF);
  static const color_1Afc61d9 = Color(0x1Afc61d9);
  static const color_fc61d9 = Color(0xfffc61d9);
  static const color_F39800 = Color(0xffF39800);
  static const color_fee900 = Color(0xfffee900);
  static const color_FCD34C = Color(0xffFCD34C);
  static const color_7B808E = Color(0xff7B808E);
  static const color_FFC59C = Color(0xffFFC59C);
  static const color_ffcf63 = Color(0xffffcf63);
  static const color_FFAD60 = Color(0xffFFAD60);
  static const color_3a0a68 = Color(0xff3a0a68);
  static const color_ffeffb = Color(0xffffeffb);
  static const color_a0a0a0 = Color(0xffa0a0a0);
  static const color_F2F2F2 = Color(0xFFF2F2F2);
  static const color_f50b4c = Color(0xFFf50b4c);
  static const color_ff004e = Color(0xFFff004e);
  static const color_f50d4b = Color(0xFFf50d4b);
  static const color_FACC00 = Color(0xFFFACC00);
  static const color_2853ff = Color(0xFF2853ff);
  static const color_e7f8ff = Color(0xFFe7f8ff);
  static const color_ebf3ff = Color(0xFFebf3ff);
  static const color_4856CC = Color(0xFF4856cc);
  static const color_FF9f63 = Color(0xFFff9f63);
  static const color_FF7497 = Color(0xFFff7497);
  static const color_F9F9F9 = Color(0xFFF9F9F9);
  static const color_d0f1ff = Color(0xFFd0f1ff);
  static const color_66aee3 = Color(0xFF66aee3);
  static const color_feb71e = Color(0xFFfeb71e);
  static const color_ff5701 = Color(0xFFff5701);
  static const color_B3B9C7 = Color(0xFFB3B9C7);
  static const color_D0F1FF = Color(0xFFD0F1FF);
  static const color_222223_80 = Color(0xCC222223);

  static const color_00b5ff = Color(0xFF00b5ff);
  static const color_E9F8FF = Color(0xFFE9F8FF);
  // 不透明度50%
  static const Color translucent_46 = Color(0x75000000);
  static const Color translucent_50 = Color(0x80000000);

  static const Color color_323232 = Color(0xff323232);
}
