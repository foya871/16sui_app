import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/novel/novel_details_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../../components/diolog/dialog.dart';
import '../../../../../components/diolog/loading/loading_view.dart';
import '../../../../../http/api/api.dart';

class NovelDetailReadChaptersView extends StatefulWidget {
  final NovelDetailsModel model;
  final List<Chapters> chapters;
  final int currentChapterIndex;
  final Function(int index, int chapterId) onChapterSelected;

  const NovelDetailReadChaptersView({
    super.key,
    required this.model,
    required this.chapters,
    required this.currentChapterIndex,
    required this.onChapterSelected,
  });

  @override
  State<NovelDetailReadChaptersView> createState() =>
      _NovelDetailReadChaptersViewState();
}

class _NovelDetailReadChaptersViewState
    extends State<NovelDetailReadChaptersView> {
  var isReverse = false.obs;

  List<Chapters> get displayChapters =>
      isReverse.value ? widget.chapters.reversed.toList() : widget.chapters;

  ///购买
  Future<bool> purchaseChapater({required Chapters chapter}) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyNovelChapter(
            fictionId: widget.model.fictionId ?? 0,
            chapterId: chapter.chapterId ?? -1,
          );
          if (response) {
            showToast('购买成功');
            Get.find<UserService>().updateAPIAssetsInfo();
            return true;
          } else {
            showToast('购买失败');
            return false;
          }
        });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      height: Get.height * 0.7,
      backgroundColor: COLOR.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.w),
        topRight: Radius.circular(10.w),
      ),
      alignment: Alignment.topLeft,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          14.verticalSpace,
          TextView(
            text: widget.model.fictionTitle ?? '书本名字',
            color: COLOR.black,
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
          ),
          5.verticalSpace,
          Row(
            children: [
              TextView(
                text: '${widget.model.end == true ? '已完结' : '连载中'}'
                    '｜本季共${widget.chapters.length}个内容'
                    '｜${widget.chapters.length}篇正文',
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
              const Spacer(),
              Obx(() => ImageView(
                    src: isReverse.value
                        ? AppImagePath.comics_Inverse_order
                        : AppImagePath.comics_formal_order,
                    width: 55.w,
                    height: 26.w,
                  ).onOpaqueTap(() => isReverse.value = !isReverse.value)),
            ],
          ),
          25.verticalSpace,
          Expanded(
            child: Obx(() => ListView.builder(
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: displayChapters.length,
                  itemBuilder: (context, index) {
                    // 计算实际章节索引（考虑倒序）
                    final chapterIndex = isReverse.value
                        ? widget.chapters.length - 1 - index
                        : index;
                    final chapter = displayChapters[index];
                    return GestureDetector(
                      onTap: () {
                        if (chapter.feeType != 0) {
                          final isVip = chapter.feeType == 1;
                          final isPay = chapter.feeType == 2;
                          final vipPermission = Get.find<UserService>().isVIP;
                          Get.back();
                          if (isVip && !vipPermission) {
                            DialogUtils.showVipDialog(
                                VipDialogType.openVIP2Full);
                            return;
                          }
                          if (isPay) {
                            //购买操作
                            DialogUtils.showVipDialog(
                              VipDialogType.dialogTypeVipSheet,
                              goldNum: '${chapter.price ?? 0}',
                              showMovieTicket: false,
                              onPayTypeSelected: (payType) async {
                                ///
                                final result =
                                    await purchaseChapater(chapter: chapter);
                                if (result) {
                                  ///
                                  widget.onChapterSelected(
                                      chapterIndex, chapter.chapterId ?? 0);
                                }
                              },
                            );
                          }
                          return;
                        }
                        widget.onChapterSelected(
                            chapterIndex, chapter.chapterId ?? 0);
                      },
                      child: _buildChapterItemView(chapter, chapterIndex),
                    );
                  },
                )),
          ),
          25.verticalSpace,
        ],
      ),
    );
  }

  Widget _buildChapterItemView(Chapters chapter, int index) {
    return Container(
      height: 46.w,
      color: COLOR.white,
      child: Row(
        children: [
          if (widget.currentChapterIndex == index) ...[
            ImageView(
              src: AppImagePath.comics_novel_current,
              width: 13.w,
              height: 13.w,
            ),
            5.horizontalSpace,
          ],
          Expanded(
              child: TextView(
            text: chapter.chapterTitle ?? "",
            fontSize: 15.w,
            color: widget.currentChapterIndex == index
                ? COLOR.themeSelectedColor
                : COLOR.color_8e8e93,
            maxLines: 1,
          )),
          10.horizontalSpace,
          chapter.feeType != 2
              ? ImageView(
                  src: chapter.feeType == 1
                      ? AppImagePath.comics_vip_exclusive
                      : AppImagePath.comics_free,
                  width: 45.w,
                  height: 15.w,
                )
              : Row(
                  children: [
                    ImageView(
                        src: AppImagePath.app_default_pay_gold_coin,
                        width: 15.w,
                        height: 15.w),
                    5.horizontalSpace,
                    TextView(
                        text: "${chapter.price}",
                        fontSize: 15.w,
                        color: COLOR.color_FF5701),
                  ],
                ),
        ],
      ),
    );
  }
}
