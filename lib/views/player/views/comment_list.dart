/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 19:50:08
 * @LastEditTime: 2025-07-03 09:11:22
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/views/comment_list.dart
 */

import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/player/views/comment_cell.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/safe_state.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../http/api/api.dart';
import '../../../model/comment/comment_model.dart';

class PlayCommentList extends StatefulWidget {
  final int videoId;
  const PlayCommentList({
    super.key,
    required this.videoId,
  });

  @override
  State<StatefulWidget> createState() => PlayerCommentsState();
}

class PlayerCommentsState extends SafeState<PlayCommentList> {
  int _page = 1;
  final _pageSize = 60;

  List<CommentModel> listData = [];
  final refreshController = EasyRefreshController();
  CommentModel? selectedItem;
  CommentModel? topModel;
  final controller = TextEditingController();
  final node = FocusNode();
  late StreamSubscription _eventSubs;

  int get _videoId => widget.videoId;

  void _refreshUI() => setState(() {});

  /// 刷新
  Future<IndicatorResult> onRefreshComments() async {
    _page = 1;
    listData.clear();
    final items = await Api.fetchVideoCommentsByVideoId(
      videoId: _videoId,
      page: _page,
      pageSize: _pageSize,
    );
    final ads = AdUtils().getAdLoadInOrder(AdApiType.COMMENT_TEXT);
    if (ads.isNotEmpty) {
      final items = ads.map((e) => CommentModel.fromAd(model: e)).toList();
      listData.addAll(items);
    }
    listData.addAll(items);
    _refreshUI();
    return IndicatorResult.success;
  }

  // 上拉加载更多
  Future<IndicatorResult> onLoadComments() async {
    _page = _page + 1;
    final items = await Api.fetchVideoCommentsByVideoId(
      videoId: _videoId,
      page: _page,
      pageSize: _pageSize,
    );
    if (items.isEmpty) return IndicatorResult.noMore;
    listData.addAll(items);
    _refreshUI();
    return IndicatorResult.success;
  }

  // 添加评论
  addComments(String content, {List<String>? img}) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.addVideoComment(
            videoId: _videoId,
            content: content,
            topId: topModel?.commentId,
            parentId: selectedItem?.commentId,
            img: img?.isNotEmpty == true ? img!.first : null,
          );
        });
    reset();
    if (result != null) {
      showToast("评论成功,请等待审核!");
      if (topModel != null && selectedItem != null) {
        CommentModel some =
            listData.firstWhere((e) => e.commentId == topModel!.commentId);
        some.replyNum += 1;
        some.replyItems?.add(result);
      } else {
        if (listData.isEmpty) {
          listData.add(result);
        } else {
          listData.insert(0, result);
        }
      }
      _refreshUI();
    }
  }

  void reset() {
    selectedItem = null;
    topModel = null;
    controller.text = "";
    node.unfocus();
    _refreshUI();
  }

  likeComment(CommentModel m) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.likeVideoComment(
            toLike: !m.isLike.value,
            commentId: m.commentId,
          );
        });
    if (result) {
      m.isLike.value = !m.isLike.value;
      if (m.isLike.value) {
        m.fakeLikes = m.fakeLikes + 1;
      } else {
        m.fakeLikes = m.fakeLikes - 1;
      }
      _refreshUI();
    }
  }

  _buildCommentList() {
    if (listData.isEmpty) return const NoData().sliverBox;
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
      sliver: SliverList.builder(
        itemCount: listData.length,
        itemBuilder: (context, index) {
          return CommentCell(
            videoId: widget.videoId,
            model: listData[index],
            tap: (v) {
              /// 回复
              selectedItem = v;
              topModel = v;
              node.requestFocus();
              _refreshUI();
            },
            tapList: (m, m1) {
              //m是顶层 m1是parent
              selectedItem = m1;
              topModel = m;
              _refreshUI();
            },
            likeLelvel1: (m) {
              likeComment(m);
            },
            likeLevel2: (m, m1) {
              likeComment(m1);
            },
          );
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    onRefreshComments();
    _eventSubs = EventBusInst.listen<VideoCommentEditEvent>((e) {
      node.requestFocus();
      _refreshUI();
    });
  }

  @override
  void dispose() {
    super.dispose();
    _eventSubs.cancel();
    node.dispose();
    controller.dispose();
    refreshController.dispose();
  }

  ///添加评论
  void sendAction() {
    if (controller.text.isEmpty) {
      node.unfocus();
      selectedItem = null;
      topModel = null;
      controller.text = "";
      _refreshUI();
      return;
    }
    addComments(controller.text);
  }

  Widget _buildBottomBox() {
    return Row(
      children: [
        Expanded(
          child: Container(
              height: 35.w,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                  color: const Color(0xfff3f5f8),
                  borderRadius: BorderRadius.circular(20.w)),
              child: SizedBox(
                height: 44.w,
                width: double.infinity,
                child: TextField(
                  cursorHeight: 20.w,
                  focusNode: node,
                  controller: controller,
                  textAlignVertical: TextAlignVertical.center,
                  textInputAction: TextInputAction.done,
                  onEditingComplete: () {
                    node.unfocus();
                    sendAction();
                  },
                  style: kTextStyle(Colors.black),
                  cursorColor: COLOR.color_999999,
                  decoration: InputDecoration(
                    hintText: selectedItem == null
                        ? "写下你的评论..."
                        : '回复@${selectedItem!.name}',
                    hintStyle: kTextStyle(COLOR.color_999999, fontsize: 14.w),
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.only(bottom: 10.w),
                    border: InputBorder.none,
                    labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
                  ),
                ),
              ).marginHorizontal(4.w)),
        ),
        10.horizontalSpace,
        AppBgView(
          width: 65.w,
          height: 30.w,
          radius: 17.5.w,
          backgroundColor: COLOR.themeSelectedColor,
          text: "发布",
          textColor: COLOR.white,
          textSize: 14.w,
          onTap: () {
            node.unfocus();
            sendAction();
          },
        )
      ],
    ).basePaddingHorizontal;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: EasyRefresh.builder(
            onRefresh: onRefreshComments,
            onLoad: onLoadComments,
            controller: refreshController,
            childBuilder: (context, physics) => CustomScrollView(
              physics: physics,
              slivers: <Widget>[
                _buildCommentList(),
              ],
            ),
          ),
        ),
        // _buildBottomBox(),
        20.verticalSpace,
      ],
    );
  }
}
