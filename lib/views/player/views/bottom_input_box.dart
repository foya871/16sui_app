/*
 * @Author: wdz
 * @Date: 2025-06-27 14:07:45
 * @LastEditTime: 2025-07-01 13:57:48
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/views/bottom_input_box.dart
 */
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/safe_state.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/player/controllers/video_play_controller.dart';

import '../../../components/diolog/loading/loading_view.dart';
import '../../../components/image_upload/image_comm.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class BottomInputBox extends StatefulWidget {
  final VideoPlayController vc;
  const BottomInputBox({super.key, required this.vc});
  @override
  State<StatefulWidget> createState() => BottomInputBoxState();
}

class BottomInputBoxState extends SafeState<BottomInputBox> {
  VideoPlayController get vc => widget.vc;
  int get _videoId => vc.video.value.videoId ?? 0;

  var _displayInput = false;
  TextEditingController controller = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');

  ///
  String? _img;

  @override
  void dispose() {
    defaultText.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() {
      if (!focusNode.hasFocus) {
        _displayInput = focusNode.hasFocus;
        controller.text = '';
        _img = null;
        setState(() {});
      }
    });
  }

  void _resetAll() {
    controller.text = '';
    _img = null;
    focusNode.unfocus();
  }

  addComemnts({
    String? content,
  }) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.addVideoComment(
            videoId: _videoId,
            content: content,
            img: _img,
          );
        });
    if (result != null) {
      showToast("评论成功,请等待审核!");
    }
    _resetAll();
  }

  Widget _buildItem({
    required String icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return SizedBox(
      height: 35.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            icon,
            width: 16.w,
            height: 16.w,
          ),
          TextView(
            text: title,
            color: const Color(0xff8e8e93),
            fontSize: 13.w,
          )
        ],
      ),
    ).onTap(() => onTap?.call());
  }

  Widget _buildTextFiled() {
    return SafeArea(
      child: Row(
        children: <Widget>[
          Expanded(
            child: Container(
              height: 35.w,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                  color: COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(18.w)),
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
                      controller: controller,
                      onSubmitted: (value) {
                        final txt = controller.text;
                        if (txt.isNotEmpty) {
                          addComemnts(content: txt);
                        }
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
                              borderSide: BorderSide(
                                  color: Color.fromRGBO(0, 0, 0, 0))),
                          focusedBorder: const UnderlineInputBorder(
                              borderSide: BorderSide(
                                  color: Color.fromRGBO(0, 0, 0, 0)))),
                    );
                  }),
            ),
          ),
          ImageComm(
            limit: 1,
            perPicMaxSize: 3,
            placeUrl: _img,
            success: (v) {
              if (v.isNotEmpty) {
                _img = v.first;
                setState(() {});
              }
            },
          ).marginOnly(left: 12.w),
          Image.asset(
            AppImagePath.community_comment_send,
            width: 24.w,
            height: 24.w,
            fit: BoxFit.fill,
          ).onOpaqueTap(() {
            ///添加评论
            final txt = controller.text;
            if (txt.isNotEmpty) {
              addComemnts(content: txt);
            }
          }).marginOnly(left: 12.w),
        ],
      ).marginBottom(15.w).marginHorizontal(15.w),
    );
  }

  @override
  Widget build(BuildContext context) {
    final video = vc.video.value;
    final favN = video.favorites ?? 0;
    final fav = video.favorite ?? false;
    final favIcon = fav ? AppImagePath.player_fav_y : AppImagePath.player_fav;

    final likeN = video.likes ?? 0;
    final like = video.like ?? false;
    final likeIcon =
        like ? AppImagePath.player_like_y : AppImagePath.player_like;
    final num = video.commentNum ?? 0;
    if (_displayInput) return _buildTextFiled();
    return SafeArea(
      child: SizedBox(
        height: 35.w,
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 35.w,
                decoration: BoxDecoration(
                    color: const Color(0xfff3f5f8),
                    borderRadius: BorderRadius.circular(17.5.w)),
                child: Row(
                  children: [
                    Image.asset(AppImagePath.short_emoji_cute,
                        width: 22.w, height: 22.w),
                    5.horizontalSpace,
                    TextView(
                      text: '评价Ta的表演',
                      style:
                          TextStyle(color: COLOR.color_9B9B9B, fontSize: 13.w),
                    )
                  ],
                ).paddingLeft(12.w),
              ).onTap(() {
                _displayInput = true;
                setState(() {});
                if (!kIsWeb) {
                  Timer.periodic(const Duration(seconds: 1), (t) {
                    t.cancel();
                    focusNode.requestFocus();
                  });
                }
              }),
            ),
            15.horizontalSpace,
            _buildItem(
              icon: favIcon,
              title: Utils.numFmt(favN),
              onTap: () => vc.toggleFav(),
            ),
            20.horizontalSpace,
            _buildItem(
                icon: likeIcon,
                title: Utils.numFmt(likeN),
                onTap: () => vc.toggleLike()),
            20.horizontalSpace,
            _buildItem(
              icon: AppImagePath.player_comment,
              title: Utils.numFmt(num),
              onTap: () => vc.tabController.animateTo(1),
            ),
          ],
        ),
      ).paddingHorizontal(12.w).marginBottom(5.w),
    );
  }
}
