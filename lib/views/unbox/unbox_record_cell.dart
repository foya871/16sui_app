import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/archive_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

class UnboxRecordCell extends StatelessWidget {
  UnboxRecordCell({
    super.key,
    required this.model,
  });

  final ArchiveModel model;
  final RxBool isExpanded = true.obs;

  @override
  Widget build(BuildContext context) {
    var typeTxt = '';
    if (model.type != null) {
      if (model.type == 'phone') {
        typeTxt = '手机号';
      } else if (model.type == 'qq') {
        typeTxt = 'QQ号';
      } else if (model.type == 'weibo') {
        typeTxt = '微博账号';
      } else if (model.type == 'identity') {
        typeTxt = '身份证号';
      }
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.color_f3f5f8,
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${Utils.dateFmt(model.createdAt ?? '', [
                            'yyyy',
                            '.',
                            'mm',
                            '.',
                            'dd'
                          ])}查询',
                      style: TextStyle(
                        color: COLOR.color_333333,
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      '$typeTxt：${model.accountNo ?? ''}',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                AppImagePath.community_unbox_record_copy,
                width: 57.w,
                height: 23.w,
              ).onOpaqueTap(() async {
                await Clipboard.setData(ClipboardData(text: model.info ?? ''));
                EasyToast.show('复制成功');
              }),
            ],
          ),
          Obx(() => Text(
                model.info ?? '',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                ),
                maxLines: isExpanded.value ? null : 4,
                overflow: isExpanded.value
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              )).marginOnly(top: 10.w),
        ],
      ).marginOnly(left: 10.w, top: 10.w, right: 10.w, bottom: 10.w),
    ).marginOnly(left: 15.w, right: 15.w, bottom: 10.w);
  }
}
