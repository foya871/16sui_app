import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/common_tag_model.dart';
import 'package:years_old_16/model/novel/novel_model.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../utils/color.dart';
import 'comics_base.dart';
import 'comics_book.dart';

/// 所有和漫画相关的model的拓展
/// 对数据二次处理

extension Ext on TagList {
  /// 标签文本颜色
  Color getExtTextColor(int index) {
    switch (index) {
      case 0:
        return COLOR.color_63d2ff;
      case 1:
        return COLOR.color_FF9f63;
      case 2:
        return COLOR.color_FF7497;
    }
    return COLOR.color_63d2ff;
  }

  /// 标签背景颜色
  Color getExtTextBackColor(int index) {
    return getExtTextColor(index).withValues(alpha: 0.1);
  }
}

extension ExtCommonTag on CommonTagModel {
  /// 标签文本颜色
  Color getExtTextColor(int index) {
    switch (index) {
      case 0:
        return COLOR.color_63d2ff;
      case 1:
        return COLOR.color_FF9f63;
      case 2:
        return COLOR.color_FF7497;
    }
    return COLOR.color_63d2ff;
  }

  /// 标签背景颜色
  Color getExtTextBackColor(int index) {
    return getExtTextColor(index).withValues(alpha: 0.1);
  }
}

extension ExtCoimcs on ComicsBookModel {
  //人气
  String get popularNum =>
      fakeWatchTimes != null ? '${Utils.numFmt(fakeWatchTimes!)}人气' : "";

  //类型（右下角）
  String get classType => classList?[0].title ?? "";

  //是否有类型
  bool get haveClass => classList?.isNotEmpty == true;

  // 右上角是否显示新
  bool get showNew => Utils.moreThanOneMonth(createdAt);

  ///新漫榜>人气榜>收藏榜>完结榜
  ///@ApiModelProperty("人气榜排行")
  // private Integer hotRankNum;
  //
  // @ApiModelProperty("新漫榜排行")
  // private Integer newRankNum;
  //
  // @ApiModelProperty("完结榜排行")
  // private Integer endRankNum;
  //
  // @ApiModelProperty("收藏榜排行")
  // private Integer likeRankNum;
  String? get leftTopText {
    String text = '';
    if ((newRankNum ?? 0) > 0) {
      text = '新漫榜第$newRankNum名';
    } else if ((hotRankNum ?? 0) > 0) {
      text = '人气榜第$hotRankNum名';
    } else if ((likeRankNum ?? 0) > 0) {
      text = '收藏榜第$likeRankNum名';
    } else if ((endRankNum ?? 0) > 0) {
      text = '完结榜第$endRankNum名';
    }
    return text;
  }

  ///是否显示左上角
  bool get showTopLeft =>
      (hotRankNum != null && hotRankNum != 0) ||
      (newRankNum != null && newRankNum != 0) ||
      (endRankNum != null && endRankNum != 0) ||
      (likeRankNum != null && likeRankNum != 0);

  Color get leftTopColor {
    Color color = COLOR.color_ffab49;
    int index = -1;
    if ((newRankNum ?? 0) > 0) {
      index = newRankNum!;
    } else if ((hotRankNum ?? 0) > 0) {
      index = hotRankNum!;
    } else if ((likeRankNum ?? 0) > 0) {
      index = likeRankNum!;
    } else if ((endRankNum ?? 0) > 0) {
      index = endRankNum!;
    }
    switch (index) {
      case 0:
        color = COLOR.color_FF4a78;
        break;
      case 1:
        color = COLOR.color_ff7349;
        break;
    }

    return color;
  }

  bool get showEnd => isEnd != null && (!showTopLeft);

  String? get serializeStatus => isEnd == true ? "完结" : '连载中';

  String get watchRecord => '看到第${hisChapterNum ?? 0}话';

  String? get serializeChapter =>
      isEnd == true ? "完结 · $chapterNewNum话" : '连载中 · 更新至$chapterNewNum话';

  String getRankBg(int position) {
    switch (position) {
      case 0:
        return AppImagePath.comics_comic_icon_rank_first;
      case 1:
        return AppImagePath.comics_comic_icon_rank_second;
      case 2:
        return AppImagePath.comics_comic_icon_rank_third;
    }

    return AppImagePath.comics_comic_icon_rank_default;
  }
}

extension NovelExt on NovelModel {
  //人气
  String get popularNum =>
      fakeWatchTimes != null ? '${Utils.numFmt(fakeWatchTimes!)}人气' : "";

  //是否有类型
  bool get haveClass => fictionType != null;

  //类型
  String get classType => fictionType == 1 ? '文字小说' : '音频小说';

  String? get serializeChapter =>
      end == true ? "完结 · $chapterNewNum话" : '连载中 · 更新至$chapterNewNum话';

  String? get serializeStatus => end == true ? "完结" : '连载中';

  String get watchRecord => '看到第$chapterNum话';

  String getRankBg(int position) {
    switch (position) {
      case 0:
        return AppImagePath.comics_comic_icon_rank_first;
      case 1:
        return AppImagePath.comics_comic_icon_rank_second;
      case 2:
        return AppImagePath.comics_comic_icon_rank_third;
    }

    return AppImagePath.comics_comic_icon_rank_default;
  }
}
