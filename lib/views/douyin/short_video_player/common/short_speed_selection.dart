import 'package:flutter/material.dart';
import 'package:flutter_popup/flutter_popup.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/safe_state.dart';
import '../../../../services/storage_service.dart';
import '../../../../utils/color.dart';

class ShortSpeedSelection extends StatefulWidget {
  const ShortSpeedSelection({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortSpeedSelection> {
  final StorageService _storageService = Get.find<StorageService>();

  Widget _buildOptions(double speed) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.all(10.w),
      ),
      padding: EdgeInsets.symmetric(vertical: 10.w),
      child: Column(
        spacing: 10.w,
        mainAxisSize: MainAxisSize.min,
        children: [0.5, 1.0, 1.5, 2.0, 3.0]
            .map(
              (e) => InkWell(
                onTap: () {
                  _storageService.setShortSettings(playSpeed: e);
                  Get.back();
                },
                child: Text(
                  '${e.toStringAsFixed(1)}X',
                  style: TextStyle(
                    color: speed == e ? COLOR.black : COLOR.white,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginSymmetric(horizontal: 40.w, vertical: 5.w),
              ),
            )
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable:
            _storageService.listenable([StorageKey.shortSettingPlaySpeed]),
        builder: (context, value, child) {
          final speed = _storageService.shortSettingPlaySpeed;
          return CustomPopup(
            contentPadding: EdgeInsets.zero,
            content: _buildOptions(speed),
            backgroundColor: COLOR.white.withValues(alpha: 0.6),
            arrowColor: COLOR.white.withValues(alpha: 0.6),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: COLOR.white,
                  width: 1.w,
                ),
                borderRadius: Styles.borderRadius.all(5.w),
              ),
              width: 49.w,
              height: 22.w,
              alignment: Alignment.center,
              child: Text(
                '${speed.toStringAsFixed(1)}X',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      );
}
