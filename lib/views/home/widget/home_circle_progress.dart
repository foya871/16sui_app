import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';

import '../../../components/diolog/dialog.dart';
import '../../../components/easy_toast.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/service/api_code.dart';
import '../../../http/service/api_error_code_wrap.dart' show ApiErrorWrap;
import '../../../model/daily_fit_user_circles.dart'
    show CheckinGiftList, DailyFitUserCircles;
import '../../../services/user_service.dart';
import 'home_cricle_lottery_dialog.dart';

class HomeCircleProgress extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return HomeCircleProgressState();
  }
}

class HomeCircleProgressState extends State<HomeCircleProgress> {
  double circleProgress = 0;
  Timer? hotTimer;
  int timerCount = 0;
  int MAX_COUNT = 5;
  DailyFitUserCircles? dailyFitUserCirclesBean;

  List<DailyFitUserCircles> dailyFitUserCircless = [];
  List<CheckinGiftList>? checkinGiftListList = [];

  @override
  void dispose() {
    super.dispose();
    hotTimer?.cancel();
  }

  @override
  void initState() {
    super.initState();
    getDailyBenefitsData().then((e) {
      Get.log("==========>circles  ${dailyFitUserCirclesBean?.circles}");
      if ((dailyFitUserCirclesBean?.circles ?? 0) < MAX_COUNT) {
        hotTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
          circleProgress += (0.5 / 60 / 5);
          if (circleProgress >= 1) {
            timerCount++;
            circleProgress = 0;
            dailyFitUserCirclesBean?.circles = timerCount;
            getDailyCircles();
          }
          if (timerCount > MAX_COUNT) {
            cancleTimer();
            timerCount = 0;
          }
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() {});
            }
          });
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ok = hotTimer?.isActive == false ||
        (dailyFitUserCirclesBean?.circles ?? 0) >= MAX_COUNT;
    if (ok) return const SizedBox.shrink();
    return Row(
      children: [
        InkWell(
          child: SizedBox(
            width: 30.w,
            height: 30.w,
            child: Stack(
              children: [
                CircularProgressIndicator(
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation(Colors.red),
                  strokeCap: StrokeCap.round,
                  value: circleProgress,
                ),
                Center(child: Image.asset(AppImagePath.home_luoli))
              ],
            ),
          ),
          onTap: () {
            String result = "";
            // if ((dailyFitUserCirclesBean?.circles ?? 0) >= MAX_COUNT) {
            //   showDialogTemp(dailyFitUserCirclesBean);
            // } else {
            checkinGiftListList?.forEach((e) {
              result = "$result ${e.giftNum}${e.giftName}";
            });
            EasyToast.show(
                "每在线2分钟奖励$result(${dailyFitUserCirclesBean?.circles ?? 0}/$MAX_COUNT)\n萝莉币可兑换VIP以及全平台资源",
                alignment: Alignment.topRight);
            // }
          },
        ),
        10.horizontalSpace,
      ],
    );
  }

  void requestData({bool isInit = false}) {
    getDailyBenefitsData(isInit: isInit);
  }

  ///获取福利任务
  getDailyBenefitsData({bool isInit = false}) async {
    try {
      dailyFitUserCirclesBean = await Api.getBaseUserReward();
    } catch (e) {
      final model = ApiErrorWrap.wrap(e);
      Get.log("==========》异常 ${model.code}");
      if (model.code == ApiCode.aiMaintain) {
        cancleTimer();
      }
    } finally {}
  }

  getDailyCircles({bool isInit = false}) async {
    try {
      Get.log("==========》异常33  开始请求  $timerCount");
      checkinGiftListList = await Api.getDailyCircles();

      if (checkinGiftListList != null) {
        if (checkinGiftListList!.isNotEmpty) {
          showToast("在线每超过2分钟，${checkinGiftListList![0].giftNum}萝莉币奖励已到账");
        }
      }
    } catch (e) {
      final model = ApiErrorWrap.wrap(e);
      Get.log("==========》异常 ${model.code}");
      if (model.code == ApiCode.aiMaintain) {
        cancleTimer();
      }
    } finally {}
  }

  void cancleTimer() {
    circleProgress = 0;
    hotTimer?.cancel();
    setState(() {});
  }
}
