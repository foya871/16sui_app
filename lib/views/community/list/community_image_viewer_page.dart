import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:years_old_16/components/popup/dialog/future_loading_dialog.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/consts.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/file_downloader.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comment/comment_dialog.dart';
import 'package:years_old_16/views/community/reward/reward_dialog.dart';

import 'community_title_cell.dart';

class CommunityImageViewerPage extends StatefulWidget {
  const CommunityImageViewerPage({
    super.key,
    required this.model,
    required this.images,
    this.index,
  });

  final CommunityModel model;
  final List<String> images;
  final int? index;

  @override
  State createState() => _CommunityImageViewerPageState();
}

class _CommunityImageViewerPageState extends State<CommunityImageViewerPage> {
  late PageController controller;
  var imgDomain = Get.find<StorageService>().imgDomain;
  var pictures = <CustomImageViewProvider>[];
  var position = 0;
  var creator = CreatorModel.fromJson({});
  final userService = Get.find<UserService>();
  var isHide = false;

  @override
  void initState() {
    initDomain();
    controller = PageController(initialPage: widget.index ?? 0);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future initDomain() async {
    position = widget.index ?? 0;
    if (widget.images.isEmpty) {
      return;
    }
    if (widget.images[0].startsWith("http")) {
      imgDomain = '';
    }
    pictures =
        widget.images.map((e) => CustomImageViewProvider(domain + e)).toList();
  }

  Future setIndex(int i) async {
    setState(() {
      position = i;
    });
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final result = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );

    if (result) {
      setState(() {
        if (isFavorite == true) {
          widget.model.favorites = (widget.model.favorites! - 1);
        } else {
          widget.model.favorites = (widget.model.favorites! + 1);
        }
        widget.model.isFavorite = !isFavorite;
      });
    }
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );

    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.likes = (widget.model.likes! - 1);
        } else {
          widget.model.likes = (widget.model.likes! + 1);
        }
        widget.model.isLike = !isLike;
      });
    }
  }

  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.model.isAttention = !isAttention;
      });
    }
  }

  Future changeHide() async {
    setState(() {
      if (isHide) {
        isHide = false;
      } else {
        isHide = true;
      }
    });
  }

  ///上报 服务器要-1
  void _reportDownloadRecord() async {
    final resp = await httpInstance.get(url: "sys/get/downloadNum");
    if (resp is Map && resp.keys.contains("downloadNum")) {
      final _ = resp["downloadNum"];
      if (_ == null || _ == 0) {
        logger.d('没下载次数了!');
      }
    }
  }

  Future<void> downloadPic(String picUrl) async {
    ///判断下载次数
    final download = Get.find<UserService>().user.downloadNum ?? 0;
    if (download == 0) {
      //次数
      showAlertDialog(
        Get.context!,
        title: "温馨提示",
        message: '您剩余下载次数为0，请前往充值或升级VIP获取下载次数！',
        rightText: "前往",
        onRightButton: () => Get.toVip(),
      );
      return;
    }

    final result = await FutureLoadingDialog.progress(
      (_) => filedownloader.downloadMediaToGallery(
        picUrl,
        onProgress: _.updateProgress,
      ),
      tips: '保存中...',
    ).show();
    if (result == null || result == FileDownloaderResult.fail) {
      EasyToast.show('保存失败');
      return;
    } else {
      EasyToast.show('保存成功');
    }
    _reportDownloadRecord();
  }

  _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        backgroundColor: COLOR.transparent,
        centerTitle: true,
        title: Text(
          "${position + 1}/${pictures.length}",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.w,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Consts.defaultBackButtonIcon,
            color: COLOR.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Stack(
            children: <Widget>[
              SizedBox(
                width: 41.w,
                height: 31.w,
              ),
              Positioned(
                left: 0,
                bottom: 0,
                child: Image.asset(
                  AppImagePath.community_share03,
                  width: 22.w,
                  height: 22.w,
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Image.asset(
                  AppImagePath.community_make_money,
                  width: 24.w,
                  height: 14.w,
                ),
              ),
            ],
          ).marginOnly(left: 15.w, right: 15.w).onOpaqueTap(() {
            Get.toShare();
          }),
        ],
      );

  _buildImageChecker() {
    return Positioned.fill(
      child: PhotoViewGallery.builder(
        pageController: controller,
        scrollPhysics: const BouncingScrollPhysics(),
        customSize: Size(Get.width, Get.height),
        builder: (BuildContext context, int index) {
          return PhotoViewGalleryPageOptions(
            imageProvider: pictures[index],
            heroAttributes: PhotoViewHeroAttributes(
              tag: index.toString(),
            ),
          );
        },
        itemCount: pictures.length,
        onPageChanged: (v) {
          setIndex(v);
        },
      ),
    );
  }

  _buildBottom() {
    if (widget.model.creator != null) {
      creator = widget.model.creator!;
    }
    var age = creator.ageInt;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: isHide == true
          ? Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_hide,
                  width: 23.w,
                  height: 23.w,
                ).marginOnly(right: 10.w, bottom: 20.w).onOpaqueTap(() {
                  changeHide();
                })
              ],
            )
          : Stack(
              children: <Widget>[
                Container(
                  width: double.infinity,
                  height: 160.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.community_shadow),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Stack(
                                  children: <Widget>[
                                    CircleImage.network(
                                      creator.logo ?? '',
                                      size: 40.w,
                                    ),
                                    if (creator.poster == true)
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: Image.asset(
                                          AppImagePath.community_authenticate,
                                          width: 15.w,
                                          height: 15.w,
                                        ),
                                      ),
                                  ],
                                ).onOpaqueTap(() {
                                  Get.toBloggerDetail(
                                      userId: creator.userId ?? 0);
                                }),
                                Text(
                                  creator.nickName ?? '',
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 15.w,
                                  ),
                                ).marginOnly(left: 5.w),
                                Container(
                                  width: 35.w,
                                  height: 15.w,
                                  decoration: BoxDecoration(
                                    color: COLOR.color_10fc61d9,
                                    borderRadius: BorderRadius.circular(12.w),
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: <Widget>[
                                        Image.asset(
                                          creator.gender == 1
                                              ? AppImagePath.community_female
                                              : AppImagePath.community_male,
                                          width: 8.w,
                                          height: 8.w,
                                        ),
                                        Text(
                                          '$age',
                                          style: TextStyle(
                                            color: creator.gender == 1
                                                ? COLOR.color_fc61d9
                                                : COLOR.color_63d2ff,
                                            fontSize: 10.w,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ).marginOnly(left: 5.w),
                                      ],
                                    ),
                                  ),
                                ).marginOnly(left: 5.w),
                                if (userService.user.userId != creator.userId &&
                                    widget.model.isAttention != true)
                                  Image.asset(
                                    widget.model.isAttention == true
                                        ? AppImagePath.community_attention
                                        : AppImagePath.community_attention_no,
                                    width: 50.w,
                                    height: 23.w,
                                  ).marginOnly(left: 5.w).onOpaqueTap(() {
                                    communityAttention(creator.userId ?? 0,
                                        widget.model.isAttention ?? false);
                                  }),
                                if (userService.user.userId != creator.userId)
                                  Image.asset(
                                    AppImagePath.community_chat,
                                    width: 50.w,
                                    height: 23.w,
                                  ).marginOnly(left: 5.w).onOpaqueTap(() {
                                    Get.toMessageDetail(
                                        conversationId: creator.userId ?? 0);
                                  }),
                              ],
                            ),
                            Image.asset(
                              isHide == true
                                  ? AppImagePath.community_hide
                                  : AppImagePath.community_hide_no,
                              width: 23.w,
                              height: 23.w,
                            ).onOpaqueTap(() {
                              changeHide();
                            }),
                          ],
                        ).marginOnly(left: 10.w, right: 10.w, bottom: 5.w),
                        CommunityTitleCell(
                                model: widget.model, imageColor: true)
                            .marginOnly(left: 10.w, right: 10.w, bottom: 10.w),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Column(
                              children: <Widget>[
                                Image.asset(
                                  widget.model.isFavorite == true
                                      ? AppImagePath.community_collect
                                      : AppImagePath.community_collect_white_no,
                                  width: 16.w,
                                  height: 16.w,
                                ),
                                Text(
                                  '${widget.model.favorites ?? 0}',
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 13.w,
                                  ),
                                ),
                              ],
                            ).onOpaqueTap(() {
                              communityFavorite(widget.model.dynamicId ?? 0,
                                  widget.model.isFavorite ?? false);
                            }),
                            Column(
                              children: <Widget>[
                                Image.asset(
                                  widget.model.isLike == true
                                      ? AppImagePath.community_praise
                                      : AppImagePath.community_praise_white_no,
                                  width: 16.w,
                                  height: 16.w,
                                ),
                                Text(
                                  '${widget.model.likes ?? 0}',
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 13.w,
                                  ),
                                ),
                              ],
                            ).onOpaqueTap(() {
                              communityPraise(widget.model.dynamicId ?? 0,
                                  widget.model.isLike ?? false);
                            }),
                            Column(
                              children: <Widget>[
                                Image.asset(
                                  AppImagePath.community_comment_white,
                                  width: 16.w,
                                  height: 16.w,
                                ),
                                Text(
                                  Utils.numFmt(widget.model.commentNum ?? 0),
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 13.w,
                                  ),
                                ),
                              ],
                            ).onOpaqueTap(() {
                              CommentDialog(
                                widget.model.dynamicId ?? 0,
                                0,
                                true,
                              ).show();
                            }),
                            Column(
                              children: <Widget>[
                                Image.asset(
                                  AppImagePath.community_save,
                                  width: 16.w,
                                  height: 16.w,
                                ),
                                Text(
                                  '保存',
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 13.w,
                                  ),
                                ),
                              ],
                            ).onOpaqueTap(() {
                              var downloadUrl = pictures[position].url;
                              downloadPic(downloadUrl);
                            }),
                            if (widget.model.tipEnable == true)
                              Column(
                                children: <Widget>[
                                  Image.asset(
                                    AppImagePath.community_reward,
                                    width: 16.w,
                                    height: 16.w,
                                  ),
                                  Text(
                                    '打赏',
                                    style: TextStyle(
                                      color: COLOR.white,
                                      fontSize: 13.w,
                                    ),
                                  ),
                                ],
                              ).onOpaqueTap(() {
                                RewardDialog(model: widget.model).show();
                              }),
                          ],
                        ).marginOnly(left: 22.w, right: 22.w, bottom: 10.w)
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.black,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildImageChecker(),
          _buildBottom(),
        ],
      ),
    );
  }
}
