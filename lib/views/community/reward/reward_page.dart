import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/pay/model/gold_model.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/model/community/reward_release_model.dart';
import 'package:years_old_16/model/community/user_brief_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/comics/comment/debounce_click.dart';
import 'package:years_old_16/views/community/reward/reward_record_page.dart';

class RewardPage extends StatefulWidget {
  const RewardPage({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _RewardPageState();
}

class _RewardPageState extends State<RewardPage> {
  var rewardRelease = RewardReleaseModel.fromJson({});
  var creator = CreatorModel.fromJson({});
  var tipUsers = <UserBriefModel>[];
  var data01 = UserBriefModel.fromJson({});
  var data02 = UserBriefModel.fromJson({});
  var data03 = UserBriefModel.fromJson({});
  final userService = Get.find<UserService>();
  var goldList = <GoldModel>[];
  var price = 0.0;

  FocusNode contentFocusNode = FocusNode();
  TextEditingController contentEditingController = TextEditingController();

  final debounceClick = DebounceClick(milliseconds: 1000);

  @override
  void initState() {
    goldList.add(GoldModel.add('1', 1.00));
    goldList.add(GoldModel.add('66', 66.0));
    goldList.add(GoldModel.add('100', 100));
    goldList.add(GoldModel.add('520', 520));
    super.initState();
  }

  @override
  void dispose() {
    contentFocusNode.dispose();
    contentEditingController.dispose();
    super.dispose();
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

  Future reward() async {
    if (price == 0) {
      EasyToast.show('请选择打赏金币');
      return;
    }

    rewardRelease.gold = price;
    rewardRelease.dynamicId = widget.model.dynamicId;
    rewardRelease.userId = creator.userId;

    if (contentEditingController.text.isNotEmpty) {
      rewardRelease.note = contentEditingController.text;
    }

    debounceClick.run(() async {
      final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.rewardRelease(model: rewardRelease);
        },
      );

      if (result) {
        EasyToast.show('打赏成功');
        Get.back();
        Get.find<UserService>().updateAPIAssetsInfo();
      }
    });
  }

  _notifyItemChanged(int position) {
    setState(() {
      for (var i = 0; i < goldList.length; i++) {
        goldList[i].isSelected = false;
      }
      goldList[position].isSelected = true;
      price = goldList[position].price ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.model.creator != null) {
      creator = widget.model.creator!;
    }
    var age = creator.ageInt;

    var tipUsers = <UserBriefModel>[];
    if (widget.model.tipUsers != null && widget.model.tipUsers!.isNotEmpty) {
      tipUsers = widget.model.tipUsers!;
      if (tipUsers.length == 1) {
        data01 = tipUsers[0];
      } else if (tipUsers.length == 2) {
        data01 = tipUsers[0];
        data02 = tipUsers[1];
      } else if (tipUsers.length >= 3) {
        data01 = tipUsers[0];
        data02 = tipUsers[1];
        data03 = tipUsers[2];
      }
    }
    return Stack(
      children: <Widget>[
        Container(
          constraints: BoxConstraints(maxHeight: 0.48.sh),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 40.w,
          bottom: 0,
          child: Container(
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: Styles.borderRadius.top(10.w),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    SizedBox(
                      width: 150.w,
                      child: tipUsers.isNotEmpty
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${widget.model.tipUserNum ?? 0}人打赏Ta',
                                  style: TextStyle(
                                    color: COLOR.black,
                                    fontSize: 12.w,
                                  ),
                                ),
                                SizedBox(
                                  width: 40.w,
                                  child: Stack(
                                    alignment: Alignment.centerRight,
                                    children: <Widget>[
                                      data03.userId != 0
                                          ? CircleImage.network(
                                              data03.logo ?? '',
                                              size: 15.w,
                                            )
                                          : SizedBox(width: 15.w, height: 15.w),
                                      Positioned(
                                        right: 10,
                                        child: data02.userId != 0
                                            ? CircleImage.network(
                                                data02.logo ?? '',
                                                size: 15.w,
                                              )
                                            : SizedBox(
                                                width: 15.w, height: 15.w),
                                      ),
                                      if (data01.userId != 0)
                                        Positioned(
                                          right: 20,
                                          child: CircleImage.network(
                                            data01.logo ?? '',
                                            size: 15.w,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ).onOpaqueTap(() {
                              Navigator.push(
                                Get.context!,
                                MaterialPageRoute(
                                  builder: (context) => RewardRecordPage(
                                      dataType: 2, userId: creator.userId ?? 0),
                                ),
                              );
                            })
                          : const SizedBox.shrink(),
                    ),
                    Row(
                      children: <Widget>[
                        Text(
                          '打赏记录',
                          style: TextStyle(
                            color: COLOR.color_9f9f9f,
                            fontSize: 12.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow_right,
                          width: 10.w,
                          height: 10.w,
                        ),
                      ],
                    ).onOpaqueTap(() {
                      Navigator.push(
                        Get.context!,
                        MaterialPageRoute(
                          builder: (context) => RewardRecordPage(
                              dataType: 2, userId: creator.userId ?? 0),
                        ),
                      );
                    }),
                  ],
                ),
                Text(
                  creator.nickName ?? '',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 15.w,
                  ),
                ).marginOnly(top: 30.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 35.w,
                      height: 15.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_10fc61d9,
                        borderRadius: BorderRadius.circular(12.w),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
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
                    ),
                    Row(
                      children: <Widget>[
                        if (creator.cityName != null &&
                            creator.cityName!.isNotEmpty)
                          Image.asset(
                            AppImagePath.community_city,
                            width: 11.w,
                            height: 11.w,
                          ),
                        Text(
                          creator.cityName ?? '',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 11.w,
                          ),
                        ).marginOnly(left: 5.w),
                      ],
                    ).marginOnly(left: 15.w),
                  ],
                ).marginOnly(top: 5.w),
                Wrap(
                  spacing: 5.w,
                  runSpacing: 5.w,
                  children: goldList.asMap().entries.map((e) {
                    var gold = e.value;
                    return Container(
                      width: 85.w,
                      height: 47.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(gold.isSelected == true
                              ? AppImagePath.community_gold_selected
                              : AppImagePath.community_gold_unselected),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Image.asset(
                            AppImagePath.community_gold_icon,
                            width: 27.w,
                            height: 27.w,
                          ),
                          Text(
                            gold.name ?? '',
                            style: TextStyle(
                              color: COLOR.black,
                              fontSize: 13.w,
                            ),
                          ).marginOnly(left: 5.w),
                        ],
                      ),
                    ).onOpaqueTap(() {
                      _notifyItemChanged(e.key);
                    });
                  }).toList(),
                ).marginOnly(top: 10.w),
                Container(
                  width: double.infinity,
                  height: 91.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.community_gold_text_bg),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: TextField(
                    focusNode: contentFocusNode,
                    controller: contentEditingController,
                    maxLines: 3,
                    maxLength: 66,
                    keyboardType: TextInputType.multiline,
                    style: TextStyle(
                      color: COLOR.black,
                      fontSize: 14.w,
                    ),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(
                          left: 15.w, top: 15.w, right: 15.w, bottom: 5.w),
                      hintText: '输入一段相对Ta说的话（选填）',
                      counterText: '',
                      hintStyle: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ).marginOnly(top: 5.w),
                Row(
                  children: <Widget>[
                    Container(
                      width: 130.w,
                      height: 37.w,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: COLOR.color_63d2ff,
                          width: 1.w,
                        ),
                        borderRadius: BorderRadius.circular(18.w),
                      ),
                      child: Center(
                        child: Text(
                          '充值金币',
                          style: TextStyle(
                            color: COLOR.color_63d2ff,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).onOpaqueTap(() {
                      Get.toWallet();
                    }),
                    Container(
                      width: 220.w,
                      height: 37.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_63d2ff,
                        borderRadius: BorderRadius.circular(18.w),
                      ),
                      child: Center(
                        child: Text(
                          '赞赏',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).marginOnly(left: 5.w).onOpaqueTap(() {
                      reward();
                    }),
                  ],
                ).marginOnly(top: 15.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      '金币余额：${userService.assets.gold}',
                      style: TextStyle(
                        color: COLOR.color_63d2ff,
                        fontSize: 13.w,
                      ),
                    ).marginOnly(right: 65.w),
                  ],
                ).marginOnly(top: 5.w),
              ],
            ).marginAll(10.w),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          child: Center(
            child: Stack(
              children: <Widget>[
                SizedBox(
                  height: 88.w,
                ),
                Container(
                  width: 70.w,
                  height: 70.w,
                  decoration: BoxDecoration(
                    color: COLOR.white,
                    borderRadius: BorderRadius.circular(35.w),
                  ),
                  child: Center(
                    child: CircleImage.network(
                      creator.logo ?? '',
                      size: 68.5.w,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Image.asset(
                    widget.model.isAttention == true
                        ? AppImagePath.community_attention
                        : AppImagePath.community_attention_no02,
                    width: 50.w,
                    height: 23.w,
                  ).onOpaqueTap(() {
                    communityAttention(
                        creator.userId ?? 0, widget.model.isAttention ?? false);
                  }),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Center(
            child: Image.asset(AppImagePath.community_close02,
                    width: 30.w, height: 30.w)
                .marginOnly(right: 15.w)
                .onOpaqueTap(() {
              Navigator.pop(context);
            }),
          ),
        ),
      ],
    );
  }
}
