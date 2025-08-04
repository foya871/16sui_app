import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/ad_banner/insert_ad.dart';
import 'package:years_old_16/components/ad_banner/text_ad.dart';
import 'package:years_old_16/components/base_page/base_loading_widget.dart';
import 'package:years_old_16/components/image_upload/image_comm.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comment/comment_list.dart';
import 'package:years_old_16/views/community/widget/community_ad.dart';
import 'package:years_old_16/views/community/detail/community_detail_page_controller.dart';
import 'package:years_old_16/views/community/detail/community_info_cell.dart';
import 'package:years_old_16/views/community/reward/reward_dialog.dart';
import 'package:years_old_16/views/community/widget/community_insert_ad.dart';
import 'package:years_old_16/views/community/widget/community_text_ad.dart';

import '../../../components/ad/ad_enum.dart';

class CommunityDetailPage extends GetView<CommunityDetailPageController> {
  const CommunityDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        title: Text(
          '帖子详情',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.black,
            fontSize: 18.w,
          ),
        ),
    leading: IconButton(
      icon: const Icon(
        Icons.arrow_back_ios,
        color: COLOR.black,
      ),
      onPressed: () => Get.back(),
    ),
        centerTitle: true,
        actions: [
          Row(
            children: <Widget>[
              Obx(() {
                return (controller.userService.user.userId !=
                        controller.creator.value.userId!)
                    ? Image.asset(
                        AppImagePath.community_chat,
                        width: 50.w,
                        height: 23.w,
                      ).onOpaqueTap(() {
                        Get.toMessageDetail(
                            conversationId:
                                controller.creator.value.userId ?? 0);
                      })
                    : const SizedBox.shrink();
              }),
              Obx(() {
                return (controller.community.value.dynamicId != 0 &&
                        controller.community.value.isAttention != true)
                    ? Image.asset(
                        controller.community.value.isAttention == true
                            ? AppImagePath.community_attention
                            : AppImagePath.community_attention_no,
                        width: 50.w,
                        height: 23.w,
                      ).marginOnly(left: 5.w).onOpaqueTap(() {
                        controller.communityAttention(
                            controller.creator.value.userId ?? 0,
                            controller.community.value.isAttention ?? false);
                      })
                    : const SizedBox.shrink();
              }),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
        ],
      );

  _buildTop() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          RichText(
            text: TextSpan(
              children: [
                if (controller.community.value.topicNames != null &&
                    controller.community.value.topicNames!.isNotEmpty)
                  ...controller.community.value.topicNames!.map((e) => TextSpan(
                        text: '#$e ',
                        style: TextStyle(
                          color: COLOR.color_63d2ff,
                          fontSize: 14.w,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => Get.toTopicDetail(topic: e ?? ''),
                      )),
                TextSpan(
                  text: controller.community.value.title ?? '',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 14.w,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '${Utils.numFmtCh(controller.community.value.watchNum ?? 0)}浏览',
                style: TextStyle(
                  color: COLOR.color_7B808E,
                  fontSize: 12.w,
                ),
              ),
              Text(
                '发布时间：${Utils.dateAgo(controller.community.value.checkAt ?? '')}',
                style: TextStyle(
                  color: COLOR.color_7B808E,
                  fontSize: 12.w,
                ),
              ),
            ],
          ).marginOnly(top: 5.w),
        ],
      ).sliver;
    });
  }

  _buildContent() {
    return SliverPadding(
      padding: EdgeInsets.only(top: 10.w),
      sliver: Obx(() => SliverList.builder(
          itemCount: controller.communityInfoList.length,
          itemBuilder: (context, index) {
            return CommunityInfoCell(
              model: controller.communityInfoList[index],
              pictures: controller.pictures,
              community: controller.community.value,
              communityList: controller.communityList,
            );
          })),
    );
  }

  _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding:
              EdgeInsets.only(left: 10.w, top: 7.w, right: 10.w, bottom: 7.w),
          color: COLOR.white,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() {
                      return Container(
                        width: controller.community.value.tipEnable == true
                            ? 168.w
                            : 215.w,
                        height: 35.w,
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.only(left: 15.w, right: 15.w),
                        decoration: BoxDecoration(
                          color: COLOR.color_f3f5f8,
                          borderRadius: BorderRadius.circular(18.w),
                        ),
                        child: Text(
                          '请输入…',
                          style: TextStyle(
                            color: COLOR.color_9B9B9B,
                            fontSize: 13.w,
                          ),
                        ),
                      ).onOpaqueTap(() {
                        controller.focusNode.requestFocus();
                      });
                    }),
                    Row(
                      children: <Widget>[
                        Obx(() {
                          return controller.community.value.tipEnable == true
                              ? Column(
                                  children: <Widget>[
                                    Image.asset(
                                      AppImagePath.community_reward,
                                      width: 16.w,
                                      height: 16.w,
                                    ),
                                    Text(
                                      '打赏',
                                      style: TextStyle(
                                        color: COLOR.color_8e8e93,
                                        fontSize: 13.w,
                                      ),
                                    ),
                                  ],
                                ).marginOnly(left: 15.w).onOpaqueTap(() {
                                  RewardDialog(
                                          model: controller.community.value)
                                      .show();
                                })
                              : const SizedBox.shrink();
                        }),
                        Obx(() {
                          return Column(
                            children: <Widget>[
                              Image.asset(
                                controller.community.value.isFavorite == true
                                    ? AppImagePath.community_collect
                                    : AppImagePath.community_collect_no,
                                width: 16.w,
                                height: 16.w,
                              ),
                              Text(
                                Utils.numFmt(
                                    controller.community.value.favorites ?? 0),
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 13.w,
                                ),
                              ),
                            ],
                          ).marginOnly(left: 15.w).onOpaqueTap(() {
                            controller.communityFavorite(
                                controller.community.value.dynamicId ?? 0,
                                controller.community.value.isFavorite ?? false);
                          });
                        }),
                        Obx(() {
                          return Column(
                            children: <Widget>[
                              Image.asset(
                                controller.community.value.isLike == true
                                    ? AppImagePath.community_praise
                                    : AppImagePath.community_praise_no,
                                width: 16.w,
                                height: 16.w,
                              ),
                              Text(
                                Utils.numFmt(
                                    controller.community.value.likes ?? 0),
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 13.w,
                                ),
                              ),
                            ],
                          ).marginOnly(left: 25.w).onOpaqueTap(() {
                            controller.communityPraise(
                                controller.community.value.dynamicId ?? 0,
                                controller.community.value.isLike ?? false);
                          });
                        }),
                        Obx(() {
                          return Column(
                            children: <Widget>[
                              Image.asset(
                                AppImagePath.community_comment,
                                width: 16.w,
                                height: 16.w,
                              ),
                              Text(
                                Utils.numFmt(
                                    controller.community.value.commentNum ?? 0),
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 13.w,
                                ),
                              ),
                            ],
                          ).marginOnly(left: 25.w).onOpaqueTap(() {
                            controller.focusNode.requestFocus();
                          });
                        }),
                      ],
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: value,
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
                          valueListenable: controller.defaultText,
                          builder: (context, value, child) {
                            return TextField(
                              focusNode: controller.focusNode,
                              maxLines: 1,
                              style: TextStyle(
                                color: COLOR.black,
                                fontSize: 13.w,
                              ),
                              controller: controller.commTextController,
                              onSubmitted: (value) {
                                controller.handleComment();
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
                    ImageComm(
                      limit: 9,
                      perPicMaxSize: 2,
                      success: (v) {
                        controller.params.value.img = v;
                      },
                    ).marginOnly(left: 12.w),
                    Image.asset(
                      AppImagePath.community_comment_send,
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    ).onOpaqueTap(() {
                      controller.handleComment();
                    }).marginOnly(left: 12.w),
                  ],
                ),
              ),
            ],
          ),
        ).marginBottom(20.w);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        FocusManager.instance.primaryFocus?.unfocus();
        return Future.value(true);
      },
      child: Scaffold(
        appBar: _buildAppBar(),
        body: Stack(
          children: [
            Flex(
              direction: Axis.vertical,
              children: <Widget>[
                Expanded(
                  child: CustomScrollView(
                    controller : controller.scrollController,
                    slivers: <Widget>[
                      _buildTop(),
                      _buildContent(),
                      CommunityTextAd(address: AdApiType.TEXT).marginOnly(bottom: 10.w).sliver,
                      CommunityInsertAd(address: AdApiType.INSERT_IMAGE).marginOnly(bottom: 10.w).sliver,
                      Obx(() {
                        return Row(
                          children: <Widget>[
                            Image.asset(
                              AppImagePath.community_line_vertical,
                              width: 4.w,
                              height: 20.w,
                              fit: BoxFit.fill,
                            ),
                            Text(
                              '全部评论（${controller.community.value.commentNum ?? 0}）',
                              style: TextStyle(
                                color: COLOR.black,
                                fontSize: 15.w,
                                fontWeight: FontWeight.w600,
                              ),
                            ).marginOnly(left: 5.w),
                          ],
                        ).marginOnly(top: 5.w, bottom: 10.w).sliver;
                      }),
                      Obx(() {
                        return CommentList(
                          dynamicId: controller.dynamicId.value,
                          reply: (CommentSendModel v, String nick) {
                            controller.defaultText.value = '回复@$nick';
                            controller.params.value = v;
                            controller.focusNode.requestFocus();
                          },
                          success: () async{
                            await Future.delayed(const Duration(seconds: 1));
                            controller.scrollController.animateTo(
                              controller.scrollController.position.maxScrollExtent,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                          },
                        );
                      }),
                    ],
                  ).marginOnly(left: 10.w, right: 10.w).onOpaqueTap(() {
                    FocusManager.instance.primaryFocus?.unfocus();
                  }),
                ),
                _buildBottom(),
              ],
            ),
            Obx(() {
              return controller.community.value.dynamicId == 0
                  ? Container(
                      color: COLOR.themColor,
                      child: const BaseLoadingWidget(),
                    )
                  : const SizedBox.shrink();
            }),
            Obx(() {
              return (controller.community.value.dynamicId != 0 &&
                      controller.showAd.value == true &&
                      controller.adId.value != 0)
                  ? Positioned(
                      left: 10,
                      right: 10,
                      bottom: 70.w,
                      child: CommunityAd(
                        model: controller.ad.value,
                        onTap: () {
                          controller.closeAd();
                        },
                      ),
                    )
                  : const SizedBox.shrink();
            }),
            // Positioned(
            //   right: 10,
            //   bottom: 120,
            //   child: Column(
            //     children: <Widget>[
            //       Image.asset(
            //         AppImagePath.community_previous,
            //         width: 33.w,
            //         height: 33.w,
            //       ).onOpaqueTap((){
            //         var dynamicId = controller.getPreviousId(controller.community.value.dynamicId ?? 0);
            //         if (dynamicId != 0) {
            //           controller.refreshWithNewId(dynamicId ?? 0);
            //         }
            //       }),
            //       Image.asset(
            //         AppImagePath.community_next,
            //         width: 33.w,
            //         height: 33.w,
            //       ).marginOnly(top: 10.w).onOpaqueTap((){
            //         var dynamicId = controller.getNextId(controller.community.value.dynamicId ?? 0);
            //         if (dynamicId != 0) {
            //           controller.refreshWithNewId(dynamicId ?? 0);
            //         }
            //       }) ,
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
