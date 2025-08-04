import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/components/ad/ad_info_model.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';

import '../../../../../components/ad/ad_enum.dart';
import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';

class ShortOperationTopAd extends StatefulWidget {
  const ShortOperationTopAd({super.key});

  @override
  State createState() => _ShortOperationTopAdState();
}

class _ShortOperationTopAdState extends SafeState<ShortOperationTopAd> {
  static var _closed = false; //  全局
  AdInfoModel? _ad;
  @override
  void initState() {
    _ad = AdUtils().getAdInfo(AdApiType.FLOATING_ICON_BOTTOM_RIGHT);
    super.initState();
  }

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_ad,
        width: 13.w,
        height: 13.w,
      ).onTap(() {
        setState(() => _closed = true);
      });

  @override
  Widget build(BuildContext context) => (_ad == null || _closed)
      ? const SizedBox.shrink()
      : Column(
          children: [
            _buildClose(),
            RectAd(_ad!, width: 75.w, height: 75.w),
          ],
        );
}
