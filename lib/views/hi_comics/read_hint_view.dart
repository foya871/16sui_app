import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/timer_utils.dart';

import '../../generate/app_image_path.dart';

class ReadHintView extends StatefulWidget {
  const ReadHintView({super.key});

  @override
  State<ReadHintView> createState() => _ReadHintViewState();
}

class _ReadHintViewState extends State<ReadHintView> {
  var hint = "上滑开始阅读（3s）".obs;
  String taskId = "read_hint";

  @override
  void initState() {
    super.initState();
    initTimer();
  }

  initTimer() {
    TimerUtils.instance.startTimer(
      taskId: taskId,
      intervalSeconds: 1,
      startImmediately: true,
      isCountdown: true,
      totalSeconds: 3,
      onTimerTick: (elapsedOrRemainingSeconds) {
        hint.value = "上滑开始阅读（${elapsedOrRemainingSeconds}s）";
      },
      onTimerFinish: () {
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      height: 278.w,
      imagePath: AppImagePath.comics_read_hint,
      child: Center(
        child: Obx(() => TextView(
              text: hint.value,
              textAlign: TextAlign.center,
              fontSize: 18.w,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ).marginTop(100.w)),
      ),
    );
  }

  @override
  void dispose() {
    TimerUtils.instance.cancelTimer(taskId);
    super.dispose();
  }
}
