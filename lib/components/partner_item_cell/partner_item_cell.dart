import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/model/sys_partner_cell_model/sys_partner_cell_model.dart';
import 'package:years_old_16/repositories/sys_partner.dart';
import 'package:years_old_16/utils/ad_jump.dart';

class PartnerItemCell extends StatelessWidget {
  const PartnerItemCell({super.key, required this.app, required this.style});

  final int style;

  final SysPartnerCellModel app;

  void _onTap() async {
    SignInRepositoryImpl().fetchClickReport(app.id!);
    jumpExternalAddress(app.link!, null);
  }

// SysPartnerCellModel
  Widget _buildZeroStyle() {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(5.w)),
          child: SizedBox(
            width: 60.w,
            height: 60.w,
            child: ImageView(src: app.icon ?? ''),
          ),
        ),
        SizedBox(
          width: 7.w,
        ),
        Expanded(
          child: Text(
            app.name ?? '',
            style: TextStyle(
              fontSize: 12.w,
              color: const Color(0xff333333),
            ),
          ),
        ),
        ClipRRect(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF52C0F),
              borderRadius: BorderRadius.circular(11), // 设置圆角
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            child: Text(
              "立即下载",
              style: TextStyle(fontSize: 11.w, color: const Color(0xffffffff)),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildOneStyle() {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1 / 1, // 正方形图片
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(5.w)),
            child: ImageView(
              src: app.icon ?? '',
            ),
          ),
        ),
        SizedBox(
          height: 12.w,
        ),
        Text(
          app.name ?? '',
          style: TextStyle(
            fontSize: 12.w,
            color: const Color(0xff18191c),
            overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _onTap();
      },
      child: style == 0 ? _buildZeroStyle() : _buildOneStyle(),
    );
  }
}
