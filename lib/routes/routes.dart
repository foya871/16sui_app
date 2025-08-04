/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-16 15:31:38
 * @FilePath: /16sui_app/lib/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/model/classify/classify_models.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/station_model.dart';
import 'package:years_old_16/model/tag/tags_model.dart';
import 'package:years_old_16/services/app_service.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/main/controllers/main_controller.dart';

import '../http/api/api.dart';
import '../model/comics/comics_book.dart';
import '../model/lives_model.dart';
import '../views/hi_comics/comic_video/hot_tipics/comic_zone_model.dart';
import '../views/player/controllers/video_play_controller.dart';
import '../zim/im_enum.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const main = '/home';

  static const stationDetailSorting = '/station/detail/sorting';
  static const stationDetailRanking = '/station/detail/ranking';
  static const stationDetailMore = '/station/detail/more';
  static const contentWh = '/content/wh';
  static const rank = '/rank';

  static const videoBox = '/videobox';

  static const launch = '/launch';
  static const videoplay = '/videoplay';
  static const liveplay = '/liveplay';

  static const portrayPlay = '/portray/play';
  static const search = '/search';
  static const searchResult = '/searchResult';
  static const tagVideos = '/tagVideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const addlitevideos = '/addlitevideos';
  static const choosetags = "/choosetags";
  static const addliteVideoRule = "/addliteVideoRule";

  ///home
  static const homeRecommend = '/homev/recommend';
  static const customCategory = '/custom/category';

  ///community
  static const communityRelease = '/community/release';
  static const communityDetail = '/community/detail';
  static const bloggerDetail = '/community/blogger/detail';
  static const topicDetail = '/community/topic/detail';
  static const rewardRankingPage = '/community/reward/rewardRankingPage';

  ///unbox
  static const unboxPage = '/unbox/unboxPage';

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';
  static const engagementStationMorePage =
      '/engagement/engagementStationMorePage';
  static const engagement_search = '/engagement/search';
  static const engagement_search_result = '/engagement/search/result';

  /// ai
  static const aiHome = '/ai/home';
  static const aiRecord = '/ai/record';
  static const aiFaceImageUpload = '/ai/faceImage/upload';
  static const aiFaceVideoUpload = '/ai/faceVideo/upload';
  static const aiFaceCustomUpload = '/ai/faceCustom/upload';

  /// comic
  static const homeComic = '/homeComic'; //漫画首页

  static const shortvideoplayer = '/shortvideoplayer';

  static const welfare = '/welfare';

  static const adultGameStrategy = '/adult/game/strategy';

  static const adultGameListByCollection = '/adult/game/list/by/collection';

  static const adultGameDetail = '/adult/game/detail';

  static const adultGameSearchResult = '/adult/game/search/result';

  static const audltGameSearchHot = '/audlt/game/search/hot';
  static const comicVideoType = '/adult/comic/video/type';

  //comics
  static const bookshelf = '/bookshelf'; //漫画书架
  static const comicRanks = '/comicRanks'; //漫画书架
  static const comicEnd = '/comicEnd'; //漫画完结
  static const comicStationMore = '/comicStationMore'; //漫画完结
  static const comicClassify = '/comicClassify'; //漫画分类
  static const comicCollection = '/comicCollection'; //漫画合集
  static const comicCollectionMore = '/comicCollectionMore'; //漫画合集更多
  static const comicTagMore = '/comicTagMore'; //漫画标签
  static const novelTagMore = '/novelTagMore'; //漫画标签

  // 抖音
  static const douYin = '/douyin';
  static const rainbowHot = '/rainbowHot';

  // 播单详情
  static const playlistDetail = '/playlistDetail';

  static const imageviewer = '/imageviewer';

  ///mine
  static const mineSetting = '/mine/setting'; //设置
  static const mineLoginRegister = '/mine/login_register'; //登录注册
  static const mineBindPhone = '/mine/bind_phone'; //绑定手机号
  static const mineEdit = '/mine/edit'; //编辑资料
  static const minePublish = '/mine/publish'; //发布
  static const mineCollect = '/mine/collect'; //收藏
  static const mineFollowFan = '/mine/follow_fan'; //关注粉丝
  static const vip = '/mine/vip'; // VIP
  static const wallet = '/mine/wallet'; // 钱包
  static const mineRechargeRecord = '/mine/recharge_record'; //充值记录
  static const mineMessageCenter = '/mine/message/message_center'; //消息中心
  static const mineMessageDetail = '/mine/message/message_detail'; //会话详情
  static const mineMessageSetting =
      '/mine/message/message_detail/setting'; //会话设置
  static const share = '/mine/share'; //分享
  static const minePromotional = '/mine/promotional'; //推广
  static const minePromotionalDetails = '/mine/promotional_details'; //推广详情
  static const withdraw = '/mine/withdraw'; //提现
  static const withdrawRecord = '/mine/withdraw_record'; //提现
  static const mineLottery = '/mine/lottery'; //福利抽奖
  static const mineLotteryRecord = '/mine/lottery/record'; //福利抽奖记录
  static const mineLotteryRedeemVip = '/mine/lottery/redeem_vip'; //兑换VIP
  static const minePurchase = '/mine/purchase'; //我的购买
  static const mineLike = '/mine/like'; //我赞过的
  static const mineInteraction = '/mine/interaction'; //我的互动
  static const minePraiseMe = '/mine/praise_me'; //获赞
  static const mineNotice = '/mine/notice'; //公告列表
  static const mineHistory = '/mine/history'; //浏览记录
  static const mineTopic = '/mine/topic'; //我的话题
  static const mineDownload = '/mine/download'; //我的下载
  static const mineFeedback = '/mine/feedback'; //帮助反馈
  static const mineAbout = '/mine/about'; //关于我们
  static const mineInviteCode = '/mine/invite_code'; // 邀请码

  /// meet

  static const callGirl = '/callGirl'; // 外围楼凤
  static const meet = '/meet'; //翻牌子
  static const selectCity = '/meet/selectCity'; //选择城市
  static const meetDetail = '/meet/meetDetail'; //楼凤详情
  static const unlockRecord = '/meet/unlockRecord'; // 翻牌子解锁记录

  /// 漫画
  static const comics = '/meet/comics'; //漫画
  static const comicsDetails = '/meet/comics/details'; //漫画详情
  static const comicsContent = '/meet/comics/content'; //漫画内容
  static const hotTopics = '/meet/hot/topics'; //热门专题
  static const hotTopicsDetail = '/meet/topics/detail'; //热门专题详情
  static const comictaglist = '/meet/topics/taglist'; //标签视频列表

  ///小说
  static const novelDetailReadText = '/novel/detail/read/text'; //小说详情-文本阅读
  static const novelDetailReadAudio = '/novel/detail/read/audio'; //小说详情-音频阅读

  /// app
  static const applicationActivity = '/applicationActivity';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome() {
    offNamed(Routes.main);
  }

  toPlayVideo({required int videoId}) {
    if (Get.isRegistered<VideoPlayController>()) {
      final vc = Get.find<VideoPlayController>();
      vc.fetchVideoDetailByVideoId(videoId);
      until(
          (route) => (route.settings.name ?? '').startsWith(Routes.videoplay));
      return;
    }
    toNamed(Routes.videoplay, arguments: videoId);
  }

  toPortrayPlay({required int portrayPicId}) => toNamed(
        Routes.portrayPlay,
        parameters: {
          'portrayPicId': portrayPicId.toString(),
        },
      );

  toVideoBoxByURL({required String url}) =>
      toNamed(Routes.commonplayer, arguments: url);

  toStationDetail(StationModel station) {
    if (station.detailStyle == StationDetailStyle.rank) {
      toNamed(
        Routes.stationDetailRanking,
        arguments: {'station': station},
      );
    } else {
      toNamed(
        Routes.stationDetailSorting,
        arguments: {'station': station},
      );
    }
  }

  ///去搜索页面
  ///[classifyId] 分类id
  ///[videoType] 视频类型 1:长视频 2:短视频
  toSearchPage({int? classifyId}) => toNamed(
        Routes.search,
        arguments: {
          'classifyId': classifyId,
        },
      );

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<CommunityModel> items, {required int? initId}) =>
      toNamed(
        Routes.shortvideoplayer,
        arguments: {'videos': items, 'initId': initId},
      );

  toDouYin({int? dynamicId}) => toNamed(
        Routes.douYin,
        arguments: {'initDynamicId': dynamicId},
      );

  toHistory({required int index}) =>
      toNamed(Routes.mineHistory, arguments: {'index': index});

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toCommunityDetail({
    required int dynamicId,
    required List<CommunityModel> communityList,
    required List<CommunityModel> postList,
  }) =>
      toNamed(
        Routes.communityDetail,
        arguments: {
          'dynamicId': dynamicId,
          'communityList': communityList,
          'postList': postList,
        },
      );

  toComicStationMore({
    required int stationId,
    required String title,
  }) =>
      toNamed(
        Routes.comicStationMore,
        arguments: {
          'stationId': stationId,
          'title': title,
        },
      );

  toComicCollectionMore({
    required int collectionId,
    required String title,
  }) =>
      toNamed(
        Routes.comicCollectionMore,
        arguments: {
          'collectionId': collectionId,
          'title': title,
        },
      );

  toComicTagMore({required int tagId, required String title}) => toNamed(
        Routes.comicTagMore,
        arguments: {
          'tagId': tagId,
          'title': title,
        },
      );

  toNovelTagMore({required int tagId, required String title}) => toNamed(
        Routes.novelTagMore,
        arguments: {
          'tagId': tagId,
          'title': title,
        },
      );

  toNovelSecondPage({required NovelSecond pageName}) {
    toNamed(
      pageName.name,
      arguments: {
        'index': 1,
      },
    );
  }

  toBloggerDetail({required int userId}) => toNamed(
        Routes.bloggerDetail,
        parameters: {
          'userId': '$userId',
        },
      );

  toTopicDetail({required String topic}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'topic': topic,
        },
      );

  toRewardPage() => toNamed(
        Routes.rewardRankingPage,
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  toEngagementStationMore(
          {required int stationId, required String stationName}) =>
      toNamed(
        Routes.engagementStationMorePage,
        parameters: {
          'stationId': '$stationId',
          'stationName': stationName,
        },
      );

  toGameDetail(int id) => toNamed(
        Routes.adultGameDetail,
        parameters: {
          "gameId": id.toString(),
        },
      );

  toAdultGameSearchResultByWord(String word) => toNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toAdultGameSearchResultByWordReplace(String word) => offNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toPlaylistDetail(int playlistId) =>
      toNamed(Routes.playlistDetail, arguments: {'playlistId': playlistId});

  toShare() => toNamed(Routes.share);

  ///去会员界面
  toVip() {
    toNamed(Routes.vip, arguments: 0);
    Api.reportAppEvent(event: AppEvent.buy_vip);
  }

  ///金币充值页面
  toWallet() {
    toNamed(Routes.vip, arguments: 1);
    Api.reportAppEvent(event: AppEvent.buy_gold);
  }

  toRank(ClassifyModel classify, ShiPinRankType rankType, String title) =>
      toNamed(
        Routes.rank,
        arguments: {'classify': classify, 'rankType': rankType, "title": title},
      );

  toTagVideos(TagsModel tag, {ClassifyModel? classify, bool? short}) =>
      toNamed(Routes.tagVideos, arguments: {
        'tag': tag,
        'classify': classify,
        'short': short,
      });

  ///直播
  toLivePlay(Girls model) => toNamed(Routes.liveplay, arguments: model);

  ///楼凤详情
  toMeetDetail({required int meetUserId}) {
    toNamed(Routes.meetDetail, arguments: {
      "meetUserId": meetUserId,
    });
  }

  // 消息设置页面
  toMessageSetting({required int conversationId}) {
    toNamed(Routes.mineMessageSetting, arguments: {
      IMMessageParamEnum.CONVERSATION_ID: conversationId,
    });
  }

  //去消息详情
  toMessageDetail(
      {required int conversationId,
      IMMessageType conversationType = IMMessageTypeEnum.USER}) {
    toNamed(Routes.mineMessageDetail, arguments: {
      IMMessageParamEnum.CONVERSATION_ID: conversationId,
      IMMessageParamEnum.CONVERSATION_TYPE: conversationType,
    });
  }

  //去漫画详情
  toComicsDetail(
      {required int comicsId, ComicsBookModel? model, bool isPrevent = false}) {
    if (kIsWeb && Get.currentRoute == Routes.comicsDetails) {
      Get.offNamed(
        Routes.comicsDetails,
        arguments: {
          'comicsId': comicsId,
          'comicsModel': model,
        },
        preventDuplicates: isPrevent,
      );
    } else {
      toNamed(
        Routes.comicsDetails,
        preventDuplicates: isPrevent,
        arguments: {
          'comicsId': comicsId,
          'comicsModel': model,
        },
      );
    }
  }

  //去漫画阅读内容
  toComicsContent(
      {required ChapterList chapter,
      required ComicsBookModel comics,
      List<ChapterList>? chapters}) {
    toNamed(Routes.comicsContent, arguments: {
      'chapter': chapter,
      'comics': comics,
      'chapters': chapters,
    });
  }

  ///去小说详情阅读页面
  ///[fictionId] 小说id
  ///[fictionType] 小说类型 1:文本 2:音频
  toNovelDetailRead(int fictionId, int fictionType) => toNamed(
        fictionType == 2
            ? Routes.novelDetailReadAudio
            : Routes.novelDetailReadText,
        arguments: fictionId,
        preventDuplicates: false,
      );

  toComicVideoType(String type) => toNamed(Routes.comicVideoType, arguments: {
        'type': type,
      });

  // 专题详情
  toComicZoneDetail(ComicZoneModel model) =>
      toNamed(Routes.hotTopicsDetail, arguments: {
        'model': model,
      });

  // 动漫标签列表
  toComicTagList(String tag) => toNamed(Routes.comictaglist, arguments: {
        'tag': tag,
      });
}
