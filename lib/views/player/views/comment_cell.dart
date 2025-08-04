import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/model/comment/comment_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/player/views/comment_sub_cell.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../http/service/api_service.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  final void Function(CommentModel) likeLelvel1;
  final void Function(CommentModel, CommentModel) likeLevel2;
  final int? videoId;

  const CommentCell({
    super.key,
    required this.model,
    this.videoId,
    required this.tap,
    required this.tapList,
    required this.likeLelvel1,
    required this.likeLevel2,
  });

  @override
  State<StatefulWidget> createState() {
    return CommentCellState();
  }
}

class CommentCellState extends State<CommentCell> {
  CommentModel get _model => widget.model;

  bool get _isAd => _model.isAd;

  bool get _isOfficial => _model.officialComment;

  String get _logo =>
      _isAd ? (_model.ad!.adImage ?? '') : _model.creator?.logo ?? '';

  String get _name =>
      _isAd ? _model.ad?.adName ?? '' : _model.creator?.nickName ?? '';

  String get content => _isAd ? _model.ad?.adDescription ?? '' : _model.content;

  String get _img => _model.img;

  //头像
  Widget _buildLogo() => CircleImage.network(_logo, size: 35.w);

  /// 获取二级回复
  Future getSecondCommentList() async {
    try {
      final params = {"videoId": widget.videoId};
      final s = await httpInstance.get(
        url: 'video/commentList',
        queryMap: {
          ...params,
          "page": 1,
          "pageSize": 100,
          "parentId": widget.model.commentId,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) return;
      widget.model.replyItems = s;
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

//名字和时间
  Widget _buildName() {
    return TextView(
      text: _name,
      fontSize: 15.w,
      color: _isAd || _isOfficial ? COLOR.themeSelectedColor : Colors.black,
    );
  }

  Widget _buildTime() {
    final time = _isAd ? '' : _model.createdAt;
    final value = Utils.dateAgo(time);
    return TextView(
        text: value, fontSize: 12.w, color: const Color(0xff8e8e93));
  }

  ///内容
  Widget _buildContent() {
    return TextView(
      text: content,
      fontSize: 13.w,
      color: _isAd ? const Color(0xff2853ff) : Colors.black,
      fontWeight: _isAd ? FontWeight.bold : FontWeight.w500,
    );
  }

  ///点赞和回复
  _buildLikeAndReply() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(() => Image.asset(
              widget.model.isLike.value
                  ? 'AppImagePath.community_like_s'
                  : 'AppImagePath.community_like',
              width: 18.w,
              height: 18.w,
            ).onOpaqueTap(() {
              widget.likeLelvel1(widget.model);
            })),
        SizedBox(width: 8.w),
        Obx(() => Text(Utils.numFmt(widget.model.fakeLikes.value),
            style: kTextStyle(COLOR.hexColor("#BEBEBE"), fontsize: 12.w))),
        Text('回复', style: kTextStyle(COLOR.hexColor("#999"), fontsize: 12.w))
            .marginOnly(left: 20.w)
            .onOpaqueTap(() {
          widget.tap(widget.model);
        }),
      ],
    );
  }

  _buildExpand() {
    return widget.model.replyNum == 0
        ? const SizedBox()
        : (widget.model.replyItems?.isEmpty ?? true)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  20.horizontalSpace,
                  Text("展开全部回复",
                          style: kTextStyle(COLOR.themeSelectedColor,
                              fontsize: 12.w))
                      .marginLeft(8.w),
                  Icon(
                    Icons.expand_more,
                    size: 20.w,
                    color: COLOR.themeSelectedColor,
                  ),
                ],
              ).marginOnly(top: 14.w).onOpaqueTap(() {
                getSecondCommentList();
              })
            : Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.model.replyItems!
                    .map((e) => CommentSubCell(
                          model: e,
                          tap: (subItem) {
                            widget.tapList(widget.model, subItem);
                          },
                          likeTap: (e) {
                            widget.likeLevel2(widget.model, e);
                          },
                        ))
                    .toList(),
              ).marginTop(14.w);
  }

  void _tapAction() {
    if (_isAd) {
      if (_model.ad != null) {
        kAdjump(_model.ad!);
      }
      return;
    } else if (_isOfficial) {
      final jump = _model.jumpUrl;
      jumpExternalAddress(jump, null);
      return;
    }
    widget.tap(widget.model);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLogo(),
        8.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildName(),
              if (!_isAd) 6.verticalSpace,
              if (!_isAd) _buildTime(),
              6.verticalSpace,
              _buildContent(),
              if (_img.isNotEmpty) 5.verticalSpace,
              if (_img.isNotEmpty)
                ImageView(
                  src: _img,
                  width: 115.w,
                  height: 115.w,
                  borderRadius: BorderRadius.circular(5.w),
                ).onTap(() => Get.toImageViewer([_img])),

              // _buildExpand(),
            ],
          ),
        ),
        8.horizontalSpace,
      ],
    ).onOpaqueTap(_tapAction).marginBottom(15.w);
  }
}
