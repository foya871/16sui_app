import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/model/community/community_info_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';

class CommunityDetailPageController extends GetxController {
  var dynamicId = 0.obs;
  late final List<CommunityModel> communityList;
  late final List<CommunityModel> postList;
  var community = CommunityModel.fromJson({}).obs;
  var creator = CreatorModel.fromJson({}).obs;
  var ad = AdInfoModel.fromJson({}).obs;
  var communityInfoList = <CommunityInfoModel>[].obs;
  var pictures = <String>[].obs;
  var showAd = false.obs;
  var adId = "".obs;
  var isPrevious = true.obs;
  var isNext = true.obs;

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('请输入…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;

  final userService = Get.find<UserService>();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    dynamicId.value = Utils.asType<int>(Get.arguments['dynamicId'])!;
    communityList =
        Utils.asType<List<CommunityModel>>(Get.arguments['communityList']) ??
            [];
    postList =
        Utils.asType<List<CommunityModel>>(Get.arguments['postList']) ?? [];

    getDynamicInfo(dynamicId.value);

    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
        showAd.value = false;
      } else {
        showComm.value = false;
        showAd.value = true;
      }
    });

    if (AdUtils().getAdInfo(AdApiType.FLOATING_ICON_BOTTOM_RIGHT) != null) {
      ad.value = AdUtils().getAdInfo(AdApiType.FLOATING_ICON_BOTTOM_RIGHT)!;
      var id = ad.value.adId;
      if (id.isNotEmpty) {
        adId.value = id;
        showAd.value = true;
      }
    }
  }

  @override
  void onClose() {
    commTextController.dispose();
    focusNode.dispose();
    showComm.dispose();
    defaultText.dispose();
    scrollController.dispose();
    super.onClose();
  }

  void checkPrevious(int currentId) {
    if (postList.isNotEmpty) {
      final currentIndex =
          postList.indexWhere((post) => post.dynamicId == currentId);
      if (currentIndex > 0) {
        isPrevious.value = true;
      } else {
        isPrevious.value = false;
      }
    }
  }

  int? getPreviousId(int currentId) {
    if (postList.isNotEmpty) {
      final currentIndex =
          postList.indexWhere((post) => post.dynamicId == currentId);
      if (currentIndex > 0) {
        final previousPost = postList[currentIndex - 1];
        if (previousPost.dynamicId != 0) {
          if (currentIndex - 1 == 0) {
            isPrevious.value = false;
          } else {
            isPrevious.value = true;
          }
          return previousPost.dynamicId;
        }
      }
    }

    isPrevious.value = false;
    return 0;
  }

  void checkNext(int currentId) {
    if (postList.isNotEmpty) {
      final currentIndex =
          postList.indexWhere((post) => post.dynamicId == currentId);
      if (currentIndex >= 0 && currentIndex < postList.length - 1) {
        isNext.value = true;
      } else {
        isNext.value = false;
      }
    }
  }

  int? getNextId(int currentId) {
    if (postList.isNotEmpty) {
      final currentIndex =
          postList.indexWhere((post) => post.dynamicId == currentId);
      if (currentIndex >= 0 && currentIndex < postList.length - 1) {
        final nextPost = postList[currentIndex + 1];
        if (nextPost.dynamicId != 0) {
          if (currentIndex == postList.length - 1) {
            isNext.value = false;
          } else {
            isNext.value = true;
          }
          return nextPost.dynamicId;
        }
      }
    }

    isNext.value = false;
    return 0;
  }

  void refreshWithNewId(int newId) {
    dynamicId.value = newId;
    communityInfoList.clear();
    pictures.clear();
    getDynamicInfo(dynamicId.value);
  }

  Future closeAd() async {
    showAd.value = false;
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      community.value = result;

      checkPrevious(community.value.dynamicId ?? 0);
      checkNext(community.value.dynamicId ?? 0);

      creator.value = community.value.creator!;
      if (community.value.contents != null) {
        for (final content in community.value.contents!) {
          switch (content.type!) {
            case 0:
              communityInfoList
                  .add(CommunityInfoModel.addText(0, content.text ?? ''));
              break;

            case 1:
              final images = content.images ?? [];
              for (int i = 0; i < images.length; i++) {
                communityInfoList
                    .add(CommunityInfoModel.addImage(1, images[i], i));
                pictures.add(images[i]);
              }
              break;

            case 2:
              if (content.video != null) {
                communityInfoList
                    .add(CommunityInfoModel.addVideo(2, content.video!));
              }
              break;
          }
        }
      }
    }
  }

  Future communityAttention(int toUserId, bool isAttention) async {
    final result = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );

    // FirebaseUtils().sendEvent(
    //   eventName: FirebaseEvent.click,
    //   pageName: FirebaseEventPage.community,
    //   eventDetailName: FirebaseEventPageDetail.focus,
    //   parameters: {"toUserId": toUserId, "isAttention": isAttention.toString()},
    // );

    if (result) {
      community.update((data) {
        data?.isAttention = !isAttention;
      });
      community.refresh();
    }
  }

  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final result = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    // FirebaseUtils().sendEvent(
    //   eventName: FirebaseEvent.click,
    //   pageName: FirebaseEventPage.community,
    //   eventDetailName: FirebaseEventPageDetail.favorite,
    //   parameters: {"dynamicId": dynamicId, "isFavorite": isFavorite.toString()},
    // );
    if (result) {
      int favorites = community.value.favorites ?? 0;
      if (isFavorite) {
        favorites = favorites - 1;
      } else {
        favorites = favorites + 1;
      }
      community.update((data) {
        data?.isFavorite = !isFavorite;
        data?.favorites = favorites;
      });
      community.refresh();
    }
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    // FirebaseUtils().sendEvent(
    //   eventName: FirebaseEvent.click,
    //   pageName: FirebaseEventPage.community,
    //   eventDetailName: FirebaseEventPageDetail.like,
    //   parameters: {"dynamicId": dynamicId, "isLike": isLike.toString()},
    // );
    if (result) {
      int likes = community.value.likes ?? 0;
      if (isLike) {
        likes = likes - 1;
      } else {
        likes = likes + 1;
      }
      bool like = community.value.isLike ?? false;
      community.update((data) {
        data?.isLike = !like;
        data?.likes = likes;
      });
      community.refresh();
    }
  }

  Future handleComment() async {
    params.value.dynamicId = community.value.dynamicId;
    params.value.content = commTextController.text;

    if (params.value.content!.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    // FirebaseUtils().sendEvent(
    //   eventName: FirebaseEvent.click,
    //   pageName: FirebaseEventPage.community,
    //   eventDetailName: FirebaseEventPageDetail.comment,
    //   parameters: {
    //     "dynamicId": community.value.dynamicId.toString(),
    //     "content": params.value.content ?? '',
    //   },
    // );
    try {
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      EasyToast.show('评论成功,请等待审核!');
      // ignore: empty_catches
    } catch (e) {}
    params.value.img = null;
    commTextController.text = '';
    defaultText.value = '请输入…';
    focusNode.unfocus();
  }
}
