/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:12
 * @LastEditTime: 2025-07-01 11:45:41
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/routes/pages.dart
 */
import 'package:get/get.dart';
import 'package:years_old_16/components/image_viewer/image_viewer_bindings.dart';
import 'package:years_old_16/components/image_viewer/image_viewer_page.dart';
import 'package:years_old_16/launch_page.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/views/application_activity/application_activity_page.dart';
import 'package:years_old_16/views/application_activity/application_activity_tab_page_controller.dart';
import 'package:years_old_16/views/call_girl/call_girl_controller.dart';
import 'package:years_old_16/views/call_girl/call_girl_page.dart';
import 'package:years_old_16/views/community/blogger/blogger_detail_page.dart';
import 'package:years_old_16/views/community/blogger/blogger_detail_page_controller.dart';
import 'package:years_old_16/views/community/comics/comics_content_page.dart';
import 'package:years_old_16/views/community/comics/comics_content_page_controller.dart';
import 'package:years_old_16/views/community/comics/comics_details_page.dart';
import 'package:years_old_16/views/community/comics/comics_page.dart';
import 'package:years_old_16/views/community/comics/comics_page_controller.dart';
import 'package:years_old_16/views/community/detail/community_detail_page.dart';
import 'package:years_old_16/views/community/detail/community_detail_page_controller.dart';
import 'package:years_old_16/views/community/release/community_release_page.dart';
import 'package:years_old_16/views/community/release/community_release_page_controller.dart';
import 'package:years_old_16/views/community/reward/reward_ranking_page.dart';
import 'package:years_old_16/views/community/reward/reward_ranking_page_controller.dart';
import 'package:years_old_16/views/community/topic/topic_detail_page.dart';
import 'package:years_old_16/views/community/topic/topic_detail_page_controller.dart';
import 'package:years_old_16/views/douyin/dou_yin_page.dart';
import 'package:years_old_16/views/douyin/dou_yin_page_bindings.dart';
import 'package:years_old_16/views/douyin/short_video_player/short_video_player_page.dart';
import 'package:years_old_16/views/douyin/short_video_player/short_video_player_page_bindings.dart';
import 'package:years_old_16/views/hi_comics/classify/classify_main/classify_main_controller.dart';
import 'package:years_old_16/views/hi_comics/collection/collection_more/collection_more_controller.dart';
import 'package:years_old_16/views/hi_comics/comic_video/comic_tag_list/comic_tag_list_view.dart';
import 'package:years_old_16/views/hi_comics/comic_video/hot_tipics/comic_zone_detail/comic_zone_detail_view.dart';
import 'package:years_old_16/views/hi_comics/end/comic_end/comic_end_controller.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/novel_detail_read_audio_page.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/novel_detail_read_audio_page_controller.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/novel_detail_read_text_page.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/novel_detail_read_text_page_controller.dart';
import 'package:years_old_16/views/hi_comics/rank/comic_rank/comic_rank_controller.dart';
import 'package:years_old_16/views/hi_comics/rank/comic_rank/comic_rank_view.dart';
import 'package:years_old_16/views/hi_comics/shelf/comic_shelf/book_shelf_view.dart';
import 'package:years_old_16/views/hi_comics/station_more/station_more_controller.dart';
import 'package:years_old_16/views/hi_comics/station_more/station_more_view.dart';
import 'package:years_old_16/views/hi_comics/tag/comic_tag/comic_tag_controller.dart';
import 'package:years_old_16/views/hi_comics/tag/comic_tag/comic_tag_view.dart';
import 'package:years_old_16/views/home/custom_category/custom_category_binding.dart';
import 'package:years_old_16/views/home/custom_category/custom_category_page.dart';
import 'package:years_old_16/views/home/home_recommend/home_recommend_binding.dart';
import 'package:years_old_16/views/home/home_recommend/home_recommend_page.dart';
import 'package:years_old_16/views/live/live_play_page.dart';
import 'package:years_old_16/views/live/live_play_page_controller.dart';
import 'package:years_old_16/views/main/bindings/main_bindings.dart';
import 'package:years_old_16/views/main/views/main_page.dart';
import 'package:years_old_16/views/meet/meet_controller.dart';
import 'package:years_old_16/views/meet/meet_detail/meet_detail_controller.dart';
import 'package:years_old_16/views/meet/meet_detail/meet_detail_page.dart';
import 'package:years_old_16/views/meet/meet_page.dart';
import 'package:years_old_16/views/meet/select_city/select_city_controller.dart';
import 'package:years_old_16/views/meet/select_city/select_city_page.dart';
import 'package:years_old_16/views/meet/unlock_record/unlock_record_controller.dart';
import 'package:years_old_16/views/meet/unlock_record/unlock_record_page.dart';
import 'package:years_old_16/views/mine/about/about_page.dart';
import 'package:years_old_16/views/mine/about/about_page_controller.dart';
import 'package:years_old_16/views/mine/collect/collect_page.dart';
import 'package:years_old_16/views/mine/collect/collect_page_controller.dart';
import 'package:years_old_16/views/mine/download/download_page.dart';
import 'package:years_old_16/views/mine/download/download_page_controller.dart';
import 'package:years_old_16/views/mine/edit/edit_page.dart';
import 'package:years_old_16/views/mine/edit/edit_page_controller.dart';
import 'package:years_old_16/views/mine/feedback/feedback_page.dart';
import 'package:years_old_16/views/mine/feedback/feedback_page_controller.dart';
import 'package:years_old_16/views/mine/follow_fan/follow_fan_page.dart';
import 'package:years_old_16/views/mine/follow_fan/follow_fan_page_controller.dart';
import 'package:years_old_16/views/mine/history/history_page.dart';
import 'package:years_old_16/views/mine/history/history_page_controller.dart';
import 'package:years_old_16/views/mine/interaction/interaction_page.dart';
import 'package:years_old_16/views/mine/interaction/interaction_page_controller.dart';
import 'package:years_old_16/views/mine/invite_code/invite_code_page.dart';
import 'package:years_old_16/views/mine/invite_code/invite_code_page_controller.dart';
import 'package:years_old_16/views/mine/like/like_page_controller.dart';
import 'package:years_old_16/views/mine/lottery/lottery_page.dart';
import 'package:years_old_16/views/mine/lottery/lottery_page_controller.dart';
import 'package:years_old_16/views/mine/lottery/record/lottery_record_page.dart';
import 'package:years_old_16/views/mine/lottery/record/lottery_record_page_controller.dart';
import 'package:years_old_16/views/mine/message/message_detail/message_detail_controller.dart';
import 'package:years_old_16/views/mine/message/message_detail/message_detail_page.dart';
import 'package:years_old_16/views/mine/message/message_setting/message_setting_controller.dart';
import 'package:years_old_16/views/mine/message/message_setting/message_setting_page.dart';
import 'package:years_old_16/views/mine/notice/notice_controller.dart';
import 'package:years_old_16/views/mine/notice/notice_page.dart';
import 'package:years_old_16/views/mine/praise_me/praise_me_page.dart';
import 'package:years_old_16/views/mine/publish/publish_page.dart';
import 'package:years_old_16/views/mine/publish/publish_page_controller.dart';
import 'package:years_old_16/views/mine/purchase/purchase_page.dart';
import 'package:years_old_16/views/mine/purchase/purchase_page_controller.dart';
import 'package:years_old_16/views/mine/setting/bind_phone/bind_phone_page.dart';
import 'package:years_old_16/views/mine/setting/bind_phone/bind_phone_page_controller.dart';
import 'package:years_old_16/views/mine/setting/login_register/login_register_page.dart';
import 'package:years_old_16/views/mine/setting/login_register/login_register_page_controller.dart';
import 'package:years_old_16/views/mine/setting/setting_page.dart';
import 'package:years_old_16/views/mine/share/promotional/promotional_details_page.dart';
import 'package:years_old_16/views/mine/share/promotional/promotional_details_page_controller.dart';
import 'package:years_old_16/views/mine/share/promotional/promotional_page.dart';
import 'package:years_old_16/views/mine/share/promotional/promotional_page_controller.dart';
import 'package:years_old_16/views/mine/share/share_page.dart';
import 'package:years_old_16/views/mine/share/share_page_controller.dart';
import 'package:years_old_16/views/mine/share/withdraw/withdraw_page.dart';
import 'package:years_old_16/views/mine/share/withdraw/withdraw_page_controller.dart';
import 'package:years_old_16/views/mine/share/withdraw/withdraw_record_page.dart';
import 'package:years_old_16/views/mine/share/withdraw/withdraw_record_page_controller.dart';
import 'package:years_old_16/views/mine/topic/topic_page.dart';
import 'package:years_old_16/views/mine/topic/topic_page_controller.dart';
import 'package:years_old_16/views/mine/vip_wallet/vip_wallet_page.dart';
import 'package:years_old_16/views/no_signal/no_net_work_page.dart';
import 'package:years_old_16/views/no_signal/no_signal.dart';
import 'package:years_old_16/views/player/common_player_page.dart';
import 'package:years_old_16/views/player/video_play_page.dart';
import 'package:years_old_16/views/portray_play/binding.dart';
import 'package:years_old_16/views/portray_play/view.dart';
import 'package:years_old_16/views/search/search_page.dart';
import 'package:years_old_16/views/search/search_page_controller.dart';
import 'package:years_old_16/views/search/search_result/search_result_page.dart';
import 'package:years_old_16/views/search/search_result/search_result_page_controller.dart';
import 'package:years_old_16/views/search/video_box/video_box_page.dart';
import 'package:years_old_16/views/search/video_box/video_box_page_bindings.dart';
import 'package:years_old_16/views/shi_pin/bindings/content/content_wh_bindings.dart';
import 'package:years_old_16/views/shi_pin/bindings/rank/shi_pin_rank_page_bindings.dart';
import 'package:years_old_16/views/shi_pin/bindings/station/station_detail_with_ranking_page_bindings.dart';
import 'package:years_old_16/views/shi_pin/bindings/station/station_detail_with_sorting_page_bindings.dart';
import 'package:years_old_16/views/shi_pin/views/content/content_wh_page.dart';
import 'package:years_old_16/views/shi_pin/views/rank/shi_pin_rank_page.dart';
import 'package:years_old_16/views/shi_pin/views/station/station_detail_with_ranking_page.dart';
import 'package:years_old_16/views/shi_pin/views/station/station_detail_with_sorting_page.dart';
import 'package:years_old_16/views/unbox/unbox_page.dart';
import 'package:years_old_16/views/unbox/unbox_page_controller.dart';
import 'package:years_old_16/views/videotag/bindings/tag_videos_page_bindings.dart';
import 'package:years_old_16/views/videotag/views/tag_videos_page.dart';

import '../views/community/adult/game_detail.dart';
import '../views/community/adult/game_detail_controller.dart';
import '../views/community/comics/comics_details_page_controller.dart';
import '../views/hi_comics/collection/collection/collection_controller.dart';
import '../views/hi_comics/collection/collection/collection_view.dart';
import '../views/hi_comics/collection/collection_more/collection_more_view.dart';
import '../views/hi_comics/comic_video/comic_video_station_more_page_controller.dart';
import '../views/hi_comics/classify/classify_main/classify_main_view.dart';
import '../views/hi_comics/comic_video/comic_video_type/comic_video_type_view.dart';
import '../views/hi_comics/comic_video/comics_video_station_more_page.dart';
import '../views/hi_comics/comic_video/hot_tipics/hot_tipics_view.dart';
import '../views/hi_comics/end/comic_end/comic_end_view.dart';
import '../views/hi_comics/shelf/comic_shelf/comic_shelf_controller.dart';
import '../views/hi_comics/tag/novel_tag/novel_tag_controller.dart';
import '../views/hi_comics/tag/novel_tag/novel_tag_view.dart';
import '../views/mine/like/like_page.dart';
import '../views/mine/lottery/redeem_vip/redeem_vip_page.dart';
import '../views/mine/lottery/redeem_vip/redeem_vip_page_controller.dart';
import '../views/mine/message/message_center/message_center_page.dart';
import '../views/mine/message/message_center/message_center_page_controller.dart';
import '../views/mine/praise_me/praise_me_page_controller.dart';
import '../views/mine/setting/setting_page_controller.dart';
import '../views/mine/vip_wallet/recharge_record/recharge_record_page.dart';
import '../views/mine/vip_wallet/recharge_record/recharge_record_page_controller.dart';
import '../views/mine/vip_wallet/vip_wallet_page_controller.dart';
import '../views/player/controllers/common_video_play_controller.dart';
import '../views/player/controllers/video_play_controller.dart';

class Pages {
  Pages._();

  static final pages = [
    GetPage(name: Routes.no_net_work, page: () => const NoNetWorkPage()),
    GetPage(name: Routes.noSignal, page: () => const NoSignalPage()),
    GetPage(
      name: Routes.main,
      page: () => const MainPage(),
      binding: MainBindings(),
    ),
    GetPage(
      name: Routes.launch,
      page: () => const LaunchPage(),
    ),
    GetPage(
      name: Routes.videoplay,
      page: () => const VideoPlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<VideoPlayController>(() => VideoPlayController());
      }),
    ),
    GetPage(
      name: Routes.liveplay,
      page: () => const LivePlayPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LivePlayPageController>(() => LivePlayPageController());
      }),
    ),
    GetPage(
      name: Routes.search,
      page: () => SearchPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchPageController());
      }),
    ),
    GetPage(
      name: Routes.searchResult,
      page: () => const SearchResultPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SearchResultPageController());
      }),
    ),
    GetPage(
      name: Routes.adultGameDetail,
      page: () => const GameDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => GameDetailController());
      }),
    ),
    GetPage(
      name: Routes.tagVideos,
      page: () => const TagVideosPage(),
      binding: TagVideosPageBindings(),
    ),
    GetPage(
      name: Routes.commonplayer,
      page: () => const CommonPlayerPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CommonVideoPlayerController>(
            () => CommonVideoPlayerController());
      }),
    ),
    GetPage(
      name: Routes.stationDetailSorting,
      page: () => const StationDetailWithSortingPage(),
      binding: StationDetailWithSortingPageBindings(),
    ),
    GetPage(
      name: Routes.stationDetailRanking,
      page: () => const StationDetailWithRankingPage(),
      binding: StationDetailWithRankingPageBindings(),
    ),
    GetPage(
      name: Routes.stationDetailMore,
      page: () => const ComicsVideoStationMorePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicVideoStationMorePageController());
      }),
    ),
    GetPage(
      name: Routes.imageviewer,
      page: () => const ImageViewer(),
      binding: ImageViewerBindings(),
    ),
    GetPage(
      name: Routes.portrayPlay,
      page: () => const PortrayPlayPage(),
      binding: PicturePlayBindings(),
    ),
    GetPage(
      name: Routes.videoBox,
      page: () => const VideoBoxPage(),
      binding: VideoBoxPageBindings(),
    ),
    GetPage(
      name: Routes.callGirl,
      page: () => const CallGirlPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CallGirlController());
      }),
    ),
    GetPage(
      name: Routes.novelDetailReadText,
      page: () => const NovelDetailReadTextPage(),
      binding: BindingsBuilder(() {
        Get.create(() => NovelDetailReadTextPageController());
      }),
    ),
    GetPage(
      name: Routes.novelDetailReadAudio,
      page: () => const NovelDetailReadAudioPage(),
      binding: BindingsBuilder(() {
        Get.create(() => NovelDetailReadAudioPageController());
      }),
    ),
    GetPage(
      name: Routes.hotTopics,
      page: () => HotTipicsPage(),
    ),
    GetPage(
      name: Routes.comicVideoType,
      page: () => ComicVideoTypePage(),
    ),
    GetPage(
      name: Routes.hotTopicsDetail,
      page: () => ComicZoneDetailPage(),
    ),
    GetPage(
      name: Routes.comictaglist,
      page: () => ComicTagListPage(),
    ),
    ...shortVideoRelated,
    ...content,
    ...home,
    ...community,
    ...unbox,
    ...comic,
    ...mine,
    ...app,
  ];

  /// ******************短视频相关
  static final shortVideoRelated = <GetPage>[
    GetPage(
      name: Routes.shortvideoplayer,
      page: () => const ShortVideoPlayerPage.local(),
      binding: ShortVideoPlayerPageBindings(),
    ),
    GetPage(
      name: Routes.douYin,
      page: () => const DouYinPage(),
      binding: DouYinPageBindings(),
    )
  ];

  static final content = <GetPage>[
    GetPage(
      name: Routes.contentWh,
      page: () => const ContentWhPage(),
      binding: ContentWhPageBindings(),
    ),
    GetPage(
      name: Routes.rank,
      page: () => const ShiPinRankPage(),
      binding: ShiPinRankPageBindings(),
    ),
  ];

  static final home = <GetPage>[
    GetPage(
      name: Routes.homeRecommend,
      page: () => const HomeRecommendPage(),
      binding: HomeRecommendBinding(),
    ),
    GetPage(
      name: Routes.customCategory,
      page: () => const CustomCategoryPage(),
      binding: CustomCategoryBinding(),
    ),
  ];

  static final community = <GetPage>[
    GetPage(
      name: Routes.communityRelease,
      page: () => const CommunityReleasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityReleasePageController());
      }),
    ),
    GetPage(
      name: Routes.communityDetail,
      page: () => const CommunityDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CommunityDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.bloggerDetail,
      page: () => const BloggerDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BloggerDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.topicDetail,
      page: () => const TopicDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.meet,
      page: () => const MeetPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MeetController());
      }),
    ),
    GetPage(
      name: Routes.selectCity,
      page: () => const SelectCityPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SelectCityController());
      }),
    ),
    GetPage(
      name: Routes.meetDetail,
      page: () => const MeetDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MeetDetailController());
      }),
    ),
    GetPage(
      name: Routes.unlockRecord,
      page: () => const UnlockRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => UnlockRecordController());
      }),
    ),
    GetPage(
      name: Routes.comics,
      page: () => const ComicsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicsPageController());
      }),
    ),
    GetPage(
      name: Routes.comicsDetails,
      page: () => ComicsDetailsPage(),
      binding: BindingsBuilder(() {
        Get.create(() => ComicsDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.comicsContent,
      page: () => const ComicsContentPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicsContentPageController());
      }),
    ),
    GetPage(
      name: Routes.rewardRankingPage,
      page: () => const RewardRankingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RewardRankingPageController());
      }),
    ),
  ];

  static final unbox = <GetPage>[
    GetPage(
      name: Routes.unboxPage,
      page: () => const UnboxPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => UnboxPageController());
      }),
    ),
  ];

  static final comic = <GetPage>[
    GetPage(
      name: Routes.bookshelf,
      page: () => const BookShelfPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BookShelfController());
      }),
    ),
    GetPage(
      name: Routes.comicRanks,
      page: () => const ComicRankPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicRankController());
      }),
    ),
    GetPage(
      name: Routes.comicEnd,
      page: () => const ComicEndPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicEndController());
      }),
    ),
    GetPage(
      name: Routes.comicStationMore,
      page: () => const StationMorePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => StationMoreController());
      }),
    ),
    GetPage(
      name: Routes.comicClassify,
      page: () => const ClassifyMainPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ClassifyMainController());
      }),
    ),
    GetPage(
      name: Routes.comicCollection,
      page: () => const CollectionPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CollectionController());
      }),
    ),
    GetPage(
      name: Routes.comicCollectionMore,
      page: () => const CollectionMorePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CollectionMoreController());
      }),
    ),
    GetPage(
      name: Routes.comicTagMore,
      page: () => const ComicTagPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ComicTagController());
      }),
    ),
    GetPage(
      name: Routes.novelTagMore,
      page: () => const NovelTagPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NovelTagController());
      }),
    ),
  ];

  static final mine = <GetPage>[
    GetPage(
      name: Routes.mineSetting,
      page: () => const SettingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SettingPageController());
      }),
    ),
    GetPage(
      name: Routes.mineLoginRegister,
      page: () => const LoginRegisterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LoginRegisterPageController());
      }),
    ),
    GetPage(
      name: Routes.mineBindPhone,
      page: () => const BindPhonePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => BindPhonePageController());
      }),
    ),
    GetPage(
      name: Routes.mineEdit,
      page: () => const EditPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => EditPageController());
      }),
    ),
    GetPage(
      name: Routes.minePublish,
      page: () => const PublishPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PublishPageController());
      }),
    ),
    GetPage(
      name: Routes.mineCollect,
      page: () => const CollectPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CollectPageController());
      }),
    ),
    GetPage(
      name: Routes.mineFollowFan,
      page: () => const FollowFanPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => FollowFanPageController());
      }),
    ),
    GetPage(
      name: Routes.vip,
      page: () => const VipWalletPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => VipWalletPageController());
      }),
    ),
    GetPage(
      name: Routes.mineRechargeRecord,
      page: () => const RechargeRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RechargeRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.withdraw,
      page: () => const WithdrawPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WithdrawPageController());
      }),
    ),
    GetPage(
      name: Routes.withdrawRecord,
      page: () => const WithdrawRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => WithdrawRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.mineMessageCenter,
      page: () => const MessageCenterPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageCenterPageController());
      }),
    ),
    GetPage(
      name: Routes.share,
      page: () => const SharePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => SharePageController());
      }),
    ),
    GetPage(
      name: Routes.minePromotional,
      page: () => const PromotionalPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PromotionalPageController());
      }),
    ),
    GetPage(
      name: Routes.minePromotionalDetails,
      page: () => const PromotionalDetailsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PromotionalDetailsPageController());
      }),
    ),
    GetPage(
      name: Routes.mineLottery,
      page: () => const LotteryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LotteryPageController());
      }),
    ),
    GetPage(
      name: Routes.mineLotteryRecord,
      page: () => const LotteryRecordPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LotteryRecordPageController());
      }),
    ),
    GetPage(
      name: Routes.mineLotteryRedeemVip,
      page: () => const RedeemVipPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => RedeemVipPageController());
      }),
    ),
    GetPage(
      name: Routes.minePurchase,
      page: () => const PurchasePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PurchasePageController());
      }),
    ),
    GetPage(
      name: Routes.mineLike,
      page: () => const LikePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => LikePageController());
      }),
    ),
    GetPage(
      name: Routes.mineInteraction,
      page: () => const InteractionPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => InteractionPageController());
      }),
    ),
    GetPage(
      name: Routes.minePraiseMe,
      page: () => const PraiseMePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => PraiseMePageController());
      }),
    ),
    GetPage(
      name: Routes.mineHistory,
      page: () => const HistoryPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => HistoryPageController());
      }),
    ),
    GetPage(
      name: Routes.mineTopic,
      page: () => const TopicPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => TopicPageController());
      }),
    ),
    GetPage(
      name: Routes.mineDownload,
      page: () => const DownloadPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => DownloadPageController());
      }),
    ),
    GetPage(
      name: Routes.mineFeedback,
      page: () => const FeedbackPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => FeedbackPageController());
      }),
    ),
    GetPage(
      name: Routes.mineAbout,
      page: () => const AboutPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AboutPageController());
      }),
    ),
    GetPage(
      name: Routes.mineInviteCode,
      page: () => const InviteCodePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => InviteCodePageController());
      }),
    ),
    GetPage(
      name: Routes.mineMessageDetail,
      page: () => const MessageDetailPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageDetailPageController());
      }),
    ),
    GetPage(
      name: Routes.mineNotice,
      page: () => const NoticePage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => NoticeController());
      }),
    ),
    GetPage(
      name: Routes.mineMessageSetting,
      page: () => const MessageSettingPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MessageSettingController());
      }),
    ),
  ];

  static final app = [
    GetPage(
      name: Routes.applicationActivity,
      page: () => const ApplicationActivityPage(),
      binding: BindingsBuilder(() {
        Get.put(ApplicationActivityTabPageController());
      }),
    )
  ];
}
