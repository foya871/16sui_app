import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/easy_button.dart';
import '../../../components/easy_toast.dart';
import '../../../components/image_upload/image_comm.dart';
import '../../../components/safe_state.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/comment/comment_send_model.dart';
import '../../../model/community/community_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../../utils/utils.dart';
import '../reward/reward_dialog.dart';

class CommunityOperationCell extends StatefulWidget {
  final CommunityModel community;
  final ValueCallback<bool>? onFocusChange;
  const CommunityOperationCell(this.community, {super.key, this.onFocusChange});

  @override
  State<CommunityOperationCell> createState() => _State();
}

class _State extends SafeState<CommunityOperationCell> {
  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  });

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
      widget.onFocusChange?.call(focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    super.dispose();
    commTextController.dispose();
    showComm.dispose();
    focusNode.dispose();
    defaultText.dispose();
  }

  Future communityFavorite() async {
    final dynamicId = widget.community.dynamicId ?? 0;
    final isFavorite = widget.community.isFavorite ?? false;
    final result = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (!result) return;

    setState(() {
      int favorites = widget.community.favorites ?? 0;
      if (isFavorite) {
        favorites = favorites - 1;
        if (favorites < 0) favorites = 0;
      } else {
        favorites = favorites + 1;
      }
      widget.community.isFavorite = !isFavorite;
      widget.community.favorites = favorites;
    });
  }

  Future communityPraise() async {
    final dynamicId = widget.community.dynamicId ?? 0;
    final isLike = widget.community.isLike ?? false;
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (!result) return;
    setState(() {
      int likes = widget.community.likes ?? 0;
      if (isLike) {
        likes = likes - 1;
        if (likes < 0) likes = 0;
      } else {
        likes = likes + 1;
      }
      widget.community.isLike = !isLike;
      widget.community.likes = likes;
    });
  }

  Future handleComment() async {
    params.dynamicId = widget.community.dynamicId;
    params.content = commTextController.text;
    if (params.content!.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params.toJson(),
      );
      params = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      EasyToast.show('评论成功');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  Widget _buildFakeInput() {
    return Container(
      width: 163.w,
      height: 35.w,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(left: 15.w, right: 15.w),
      decoration: BoxDecoration(
        color: COLOR.color_f3f5f8,
        borderRadius: BorderRadius.circular(18.w),
      ),
      child: Row(
        children: [
          Image.asset(
            AppImagePath.short_emoji_cute,
            width: 22.w,
            height: 22.w,
          ),
          Text(
            '评价Ta的表演',
            style: TextStyle(color: COLOR.color_9B9B9B, fontSize: 13.w),
          )
        ],
      ),
    ).onOpaqueTap(() {
      focusNode.requestFocus();
    });
  }

  Widget _buildOneOperation(
          {required String icon, required String text, Function? onTap}) =>
      EasyButton.child(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(icon, width: 16.w, height: 16.w),
            1.verticalSpaceFromWidth,
            Text(
              text,
              style: TextStyle(color: COLOR.color_8e8e93, fontSize: 13.w),
            ),
          ],
        ),
        width: 31.w,
        height: 49.w,
        onTap: onTap,
      );

  Widget _buildRewardBtn() => _buildOneOperation(
        icon: AppImagePath.community_reward,
        text: '打赏',
        onTap: () => RewardDialog(model: widget.community).show(),
      );

  Widget _buildFavBtn() => _buildOneOperation(
        icon: widget.community.isFavorite == true
            ? AppImagePath.community_collect
            : AppImagePath.community_collect_no,
        text: Utils.numFmt(widget.community.favorites ?? 0),
        onTap: communityFavorite,
      );

  Widget _buildLikeBtn() => _buildOneOperation(
        icon: widget.community.isLike == true
            ? AppImagePath.community_praise
            : AppImagePath.community_praise_no,
        text: Utils.numFmt(widget.community.likes ?? 0),
        onTap: communityPraise,
      );

  Widget _buildCommentBtn() => _buildOneOperation(
      icon: AppImagePath.community_comment,
      text: Utils.numFmt(widget.community.commentNum ?? 0),
      onTap: () => focusNode.requestFocus());

  Widget _buildOperationBtns(bool visible) {
    return Visibility(
      visible: visible,
      maintainState: true,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildFakeInput(),
          Row(
            spacing: 10.w,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.community.tipEnable == true) _buildRewardBtn(),
              _buildFavBtn(),
              _buildLikeBtn(),
              _buildCommentBtn(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(bool visible) {
    return Visibility(
      visible: visible,
      maintainState: true,
      child: Row(
        children: <Widget>[
          Container(
            width: 260.w,
            height: 35.w,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              color: COLOR.color_f3f5f8,
              borderRadius: BorderRadius.circular(18.w),
            ),
            child: ValueListenableBuilder(
                valueListenable: defaultText,
                builder: (context, value, child) {
                  return TextField(
                    focusNode: focusNode,
                    maxLines: 1,
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 13.w,
                    ),
                    controller: commTextController,
                    onSubmitted: (value) {
                      handleComment();
                    },
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.only(bottom: 11.w, left: 15.w),
                        hintText: value,
                        hintStyle: TextStyle(
                          color: COLOR.color_9B9B9B,
                          fontSize: 13.w,
                        ),
                        enabledBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                        focusedBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
                  );
                }),
          ),
          ImageComm(
            limit: 9,
            success: (v) {
              params.img = v;
            },
          ).marginOnly(left: 12.w),
          Image.asset(
            AppImagePath.community_comment_send,
            width: 24.w,
            height: 24.w,
            fit: BoxFit.fill,
          ).onOpaqueTap(() {
            handleComment();
          }).marginOnly(left: 12.w),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: showComm,
      builder: (context, value, child) {
        return Container(
          height: 50.w,
          color: COLOR.white,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(child: _buildOperationBtns(!value)),
              _buildTextField(value),
            ],
          ).baseMarginHorizontal,
        );
      },
    );
  }
}
