part of 'api.dart';

extension ApiMine on _Api {
  ///用户注册||用户登陆
  ///[isRegister] true 注册   false 登陆
  Future<UserInfo?> userRegisterLogin({
    required isRegister,
    required String account,
    required String password,
  }) async {
    try {
      final response = await httpInstance.post(
        url: isRegister ? 'user/register' : 'user/account/login',
        body: {'account': account, 'password': password},
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取验证码
  Future<bool> getVerificationCode({required String mobile}) async {
    try {
      await httpInstance.post(
        url: 'user/captcha',
        body: {'mobile': mobile},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///绑定手机或者更换手机
  Future<bool> bindPhone(
      {required String mobile, required String captcha}) async {
    try {
      await httpInstance.post(
        url: 'user/bind/mobile',
        body: {'mobile': mobile, 'captcha': captcha},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///修改资料
  Future<bool> modifyInfo(
      {String? age,
      String? bgImg,
      String? code,
      int? gender,
      String? logo,
      String? nickName,
      String? personSign,
      List<String>? tag}) async {
    Map<String, dynamic> body = {};
    if (age != null && age.isNotEmpty) {
      body['age'] = age;
    }
    if (bgImg != null && bgImg.isNotEmpty) {
      body['bgImg'] = bgImg;
    }
    if (code != null && code.isNotEmpty) {
      body['code'] = code;
    }
    if (gender != null && gender != 0) {
      body['gender'] = gender;
    }
    if (logo != null && logo.isNotEmpty) {
      body['logo'] = logo;
    }
    if (nickName != null && nickName.isNotEmpty) {
      body['nickName'] = nickName;
    }
    if (personSign != null && personSign.isNotEmpty) {
      body['personSign'] = personSign;
    }
    if (tag != null && tag.isNotEmpty) {
      body['tags'] = tag;
    }

    try {
      await httpInstance.post(
        url: 'user/modify/info',
        body: body,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取社区列表
  ///[status] 1-审核中，2-审核通过，3-审核拒绝
  Future<List<CommunityModel>> getUserDynamicLists({
    required int userId,
    required int page,
    int pageSize = 20,
    int dynamicType = 0,
    int status = 0,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'userId': userId
    };
    if (status > 0) {
      request['status'] = status;
    }
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/person/list',
        queryMap: request,
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///我的收藏 综合
  ///[type] 1-视频 2-帖子 3-漫画 4-动漫 5-小说 6-外围楼凤 7-成人游戏
  Future<List<dynamic>> getFavorites({
    required int type,
    required Map<String, dynamic> requestParams,
  }) async {
    try {
      //视频和动漫用一个
      var url = 'video/userFavorites';
      if (type == 2) {
        url = 'community/dynamic/userFavoriteList';
      } else if (type == 3) {
        url = 'comics/like/list';
      } else if (type == 5) {
        url = 'fiction/like/list';
      } else if (type == 6) {
        url = 'meet/user/like/list';
      } else if (type == 7) {
        url = 'adultgame/queryUserFavoriteGames';
      }
      final response = await httpInstance.get(
        url: url,
        queryMap: requestParams,
        complete: (json) {
          if (type == 1 || type == 4) {
            return VideoBaseModel.fromJson(json);
          } else if (type == 2) {
            return CommunityModel.fromJson(json);
          } else if (type == 3) {
            return ComicsBookModel.fromJson(json);
          } else if (type == 5) {
            return NovelModel.fromJson(json);
          } else if (type == 6) {
            return MeetUserListModel.fromMap(json);
          } else if (type == 7) {
            return AdultGameListItemModel.fromJson(json);
          }
          return null;
        },
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///关注列表、粉丝列表
  ///[isFans] true 粉丝列表  false 关注列表
  Future<List<FansFollowerModel>> getFansFollowers({
    required bool isFans,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      List<FansFollowerModel> response = await httpInstance.get(
        url: isFans ? 'user/fansList' : 'user/attentionList',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: FansFollowerModel.fromJson,
      );

      return response;
    } catch (e) {
      return [];
    }
  }

  ///获取充值记录
  ///[tranType] 2:VIP记录 3:金币记录
  Future<List<RecordModel>> geRechargeRecordList({
    required int tranType,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get<RecordModel>(
        url: 'tran/view/list',
        queryMap: {
          'tranType': tranType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: RecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///用户推广统计
  Future<PromoteIncomeStatModel?> getPromoteIncomeStat() async {
    try {
      final response = await httpInstance.get(
        url: 'user/promoteIncomeStat',
        complete: PromoteIncomeStatModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取推广明细
  Future<List<PromoteIncomeRecordModel>> getPromoteRecord({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'user/promoteDetail',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: PromoteIncomeRecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取抽奖信息
  Future<LotteryInfoModel?> getLotteryInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'act/web/welfareCarousel/getActInfo',
        complete: LotteryInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///转盘奖品列表
  Future<List<LotteryModel>> getRoulettePrizes() async {
    try {
      final response = await httpInstance.get(
        url: 'act/web/welfareCarousel/prize/list',
        complete: LotteryModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///开始抽奖
  Future<LotteryModel?> startLottery() async {
    try {
      final response = await httpInstance.post(
        url: 'act/web/welfareCarousel/lottery',
        complete: LotteryModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///中奖记录
  ///[type] 所有中奖记录，2-我的中奖纪录
  Future<List<WinningModel>> getWinningRecord({
    required int page,
    int pageSize = 20,
    int type = 1,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'act/web/welfareCarousel/lottery/record',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: WinningModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///查询所有奖励明细
  Future<List<RewardDetailModel>> getAllRewardDetail({
    required List<int> type,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'dailyFitUser/rewardInfo',
        queryMap: {
          'type': type,
          'page': page,
          'pageSize': pageSize,
        },
        complete: RewardDetailModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///查询福利任务信息
  Future<List<CheckInDailyBenefitsModel>> getDailyBenefits() async {
    try {
      final response = await httpInstance.get(
        url: 'dailyFitUser/fitUserInfo',
        complete: CheckInDailyBenefitsModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///查询兑换VIP列表
  Future<List<RedeemVipModel>> getRedeemVipList() async {
    try {
      final response = await httpInstance.get(
        url: 'signIn/getExchangeList',
        complete: RedeemVipModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///兑换VIP
  Future<bool> startRedeem(int exchangeId) async {
    try {
      await httpInstance.post(
        url: 'signIn/exchange',
        body: {'exchangeId': exchangeId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///我的购买 综合
  ///[type] 1-视频 2-帖子 3-漫画 4-动漫 5-小说 6-外围楼凤 7-成人游戏
  Future<List<dynamic>> getPurchases({
    required int type,
    required int page,
    String lastId = '',
    int pageSize = 30,
  }) async {
    ///视频和动漫用一个
    var url = 'video/userPurVideo';
    if (type == 2) {
      url = 'community/dynamic/user/purList';
    } else if (type == 3) {
      url = '/api/comics/buy/list';
    } else if (type == 5) {
      url = 'fiction/buy/list';
    } else if (type == 6) {
      url = 'meet/user/myUnlockList';
    } else if (type == 7) {
      url = 'adultgame/getBuyGameRecord';
    }
    try {
      final response = await httpInstance.get(
        url: url,
        queryMap: {
          if (type == 1 || type == 4) 'videoMark': type == 1 ? 1 : 2,
          if (type == 5) 'lastId': lastId,
          'page': page,
          'pageSize': pageSize
        },
        complete: (json) {
          if (type == 1 || type == 4) {
            return VideoBaseModel.fromJson(json);
          } else if (type == 2) {
            return CommunityModel.fromJson(json);
          } else if (type == 3) {
            return ComicsBookModel.fromJson(json);
          } else if (type == 5) {
            return NovelModel.fromJson(json);
          } else if (type == 6) {
            return MeetUserListModel.fromMap(json);
          } else if (type == 7) {
            return AdultGameListItemModel.fromJson(json);
          }
          return null;
        },
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///我的喜欢 综合
  ///[type] 1-视频 2-帖子 3-动漫
  Future<List<dynamic>> getLikes({
    required int type,
    required int page,
    int pageSize = 30,
  }) async {
    ///视频和动漫用一个
    var url = 'video/userLikes';
    if (type == 2) {
      url = 'community/dynamic/userlikeList';
    }
    try {
      final response = await httpInstance.get(
        url: url,
        queryMap: {
          if (type != 2) 'videoMark': type == 1 ? 1 : 2,
          'page': page,
          'pageSize': pageSize
        },
        complete: (json) {
          if (type == 1 || type == 3) {
            return VideoBaseModel.fromJson(json);
          } else {
            return CommunityModel.fromJson(json);
          }
        },
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取观看记录
  Future<WatchHistoryModel?> getWatchHistory({
    required Map<String, dynamic> requestParams,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'search/browseHistory',
        queryMap: requestParams,
        complete: WatchHistoryModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///我的话题列表
  Future<List<CommunityTopicModel>> getMyTopicList(
      {required int page, int pageSize = 20}) async {
    try {
      final response = await httpInstance.get(
        url: 'topic/subscribe/list',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: CommunityTopicModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///提交反馈
  Future<bool> submitFeedback(
      {required String content, required List<String> images}) async {
    try {
      Map<String, dynamic> body = {
        'content': content,
      };
      if (images.isNotEmpty) {
        body['images'] = images;
      }
      await httpInstance.post(
        url: 'news/put/feedback',
        body: body,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///加群开车
  Future<List<OfficialCommunityModel>> getOfficialGroup() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/group/list',
        complete: OfficialCommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///永久网址
  Future<List<PermanentAddressModel>> getPermanentAddress() async {
    try {
      final response = await httpInstance.get(
        url: 'sys/getPermanentAddress',
        complete: PermanentAddressModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.e(e);
      return [];
    }
  }

  ///删除话题
  Future<bool> exitTopic({required String topicId}) async {
    try {
      await httpInstance.post(
        url: 'topic/cancel/subscribe',
        body: {'id': topicId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

//用户推广记录
  Future<List<ShareRecordModel>?> getShareRecordList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ShareRecordModel>(
        url: 'user/getUserProcess',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ShareRecordModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<MineMessageModel>?> getMineMessageList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<MineMessageModel>(
        url: 'information/user/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: MineMessageModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

//用户收藏视频
  Future<List<VideoBaseModel>?> getUserFavoritesList({
    required int page,
    required int pageSize,
    required int videoMark, //1-长视频 2-短视频
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/likeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

//用户收藏资源
  Future<List<ResourceModel>?> getUserFavoritesResourceList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ResourceModel>(
        url: 'resource/userLikeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ResourceModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取提现记录
  Future<List<WithdrawRecordModel>> geUserWithDrawRecordList({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'wd/record',
        queryMap: {'page': page, 'pageSize': pageSize},
        complete: WithdrawRecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

//获取分享链接
  Future<ShareRespModel?> getShareLink() async {
    final resp = await httpInstance.get<ShareRespModel>(
      url: 'user/shared/link',
      complete: ShareRespModel.fromJson,
    );
    return resp;
  }

//在线客服
  Future<ServiceModel?> getOnlineService() async {
    try {
      final resp = await httpInstance.get<ServiceModel>(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

//获取支付链接
  Future<PayLinkModel?> getRechargeUrl(RechargeRequestModel req) async {
    try {
      final resp = await httpInstance.post<PayLinkModel>(
        url: 'rech/sumbit',
        body: req.toJson(),
        complete: PayLinkModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

// 获取支付链接 authored by dzw
  Future<BaseRespModel> buyToFetchResult(RechargeRequestModel req) {
    return ApiCode.warp(
      httpInstance.post(
        url: 'rech/sumbit',
        body: req.toJson(),
      ),
    );
  }

//我的发布--帖子-删除
//我的发布--斗阴
  Future<List<VideoBaseModel>?> getPublicationsVideosList({
    required int userId,
    required int videoStatus,
    required int videoMark,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'userId': userId,
          'videoMark': videoMark,
          'videoStatus': videoStatus,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      logger.d("==============");
      return null;
    }
  }

  ///我邀请的人
  Future<List<SpreadUserModel>?> fecthSpreadUserList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<SpreadUserModel>(
        url: 'user/getUserProcess',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SpreadUserModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///会员卡和金币列表
  Future<VipGoldTypeModel?> getVipGoldCards() async {
    try {
      final response = await httpInstance.get(
        url: 'user/vip/card/list',
        complete: VipGoldTypeModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///帖子收益详情
  Future<List<BuyDynamic>?> getBuyDynamicDetails(
      {required int page, required int dynamicId}) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/user/purDetails',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'dynamicId': dynamicId,
        },
        complete: BuyDynamic.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return null;
    }
  }

  ///视频收益详情
  Future<List<BuyDynamic>?> getBuyVideoDetails(
      {required int page, required int videoId, required int videoMark}) async {
    try {
      final response = await httpInstance.get(
        url: 'video/getPurVideoRecordByVideoId',
        queryMap: {
          'page': page,
          'pageSize': 20,
          'videoId': videoId,
          'videoMark': videoMark,
        },
        complete: BuyDynamic.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return null;
    }
  }

//删除审核未通过的视频
  Future<bool> delCheckVideo({
    required List<int> videoId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'video/delAuditFailVideo',
        body: {
          'videoId': videoId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

//删除审核未通过的G圈
  Future<bool> delCheckCommunity({
    required List<int> dynamicIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'community/dynamic/del',
        body: {
          'dynamicIds': dynamicIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取提现配置
  Future<WithdrawConfigModel?> getWithdrawalConfig() async {
    try {
      List<WithdrawConfigModel>? response = await httpInstance.get(
        url: "wd/config",
        complete: WithdrawConfigModel.fromJson,
      );
      if (response == null || response.isEmpty) {
        return null;
      }
      return response.first;
    } catch (e) {
      logger.e(e);
      return null;
    }
  }

  ///申请提现
  ///[payType]提现方式 (0-余额; 1-支付宝; 2-微信; 3-云闪付)
  ///[purType]提现货币类型 (1-余额; 2-金币)
  ///[accountNo]收款人账号
  ///[receiptName]收款人姓名
  Future<bool> applyWithdrawal({
    required String money,
    required String receiptName,
    required String accountNo,
    required int payType,
    required int purType,
  }) async {
    try {
      await httpInstance.post(
        url: "wd/apply",
        body: {
          "accountNo": accountNo,
          "money": money,
          "payType": payType,
          "purType": purType,
          "receiptName": receiptName
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///兑换VIP
  Future<bool> redeemVip({
    required String reCode,
  }) async {
    try {
      await httpInstance.post(
        url: "user/redeem/vip",
        body: {"reCode": reCode},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> exchange({
    required int satisfyType,
  }) async {
    try {
      await httpInstance.post(
        url: "user/satisfy/exchange",
        body: {"satisfyType": satisfyType},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ExchangeModel>?> getExchangeRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ExchangeModel>(
        url: 'user/satisfy/exRecord',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ExchangeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
