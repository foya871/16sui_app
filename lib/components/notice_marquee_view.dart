import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../utils/color.dart';
import '../generate/app_image_path.dart';
import '../model/home_ann_modle.dart';
import '../services/app_service.dart';
import '../utils/ad_jump.dart';

class NoticeMarqueeView extends StatefulWidget {
  final bool isOtherAnn;
  final bool isHome;
  final Color backgroundColor;
  late final double? height;
  final double? radius;
  final int? type; //1首页公告
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onClose;

  NoticeMarqueeView({
    super.key,
    required this.isOtherAnn,
    this.isHome = false,
    this.backgroundColor = COLOR.color_f3f5f8,
    this.height,
    this.type,
    this.radius,
    this.padding,
    this.onClose,
  });

  @override
  State<NoticeMarqueeView> createState() => _NoticeMarqueeViewState();
}

class _NoticeMarqueeViewState extends State<NoticeMarqueeView>
    with SingleTickerProviderStateMixin {
  final appService = Get.find<AppService>();
  int currentIndex = 0;
  late AnimationController _controller;
  late Animation<Offset> _animation;
  bool _isPausedAtCenter = false;
  bool _isShow = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 10000), // 总动画时长
      vsync: this,
    );
    _animation = Tween<Offset>(
      begin: const Offset(1, 0),
      end: const Offset(-1, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _controller.addListener(_animationListener);
    _startMarquee();
  }

  @override
  void dispose() {
    _controller.removeListener(_animationListener);
    _controller.dispose();
    super.dispose();
  }

  void _startMarquee() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward(from: 0);
    });
  }

  void _animationListener() {
    // 0.0 ~ 1.0, 0.5时正中间
    if (!_isPausedAtCenter && _controller.value >= 0.5) {
      _isPausedAtCenter = true;
      _controller.stop();
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          _controller.forward(from: 0.5);
        }
      });
    }
    // 动画结束，切换下一条
    if (_controller.status == AnimationStatus.completed) {
      _isPausedAtCenter = false;
      if (_currentList.isNotEmpty) {
        setState(() {
          currentIndex = (currentIndex + 1) % _currentList.length;
        });
      }
      _controller.forward(from: 0);
    }
  }

  List<HomeAnnModle> get _currentList =>
      widget.isOtherAnn ? appService.annOther.value : appService.annHome.value;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final list = _currentList;
      if (list.isEmpty) {
        return const SizedBox.shrink();
      }
      if (currentIndex >= list.length) currentIndex = 0;
      return _buildView(list);
    });
  }

  Widget _buildView(List<HomeAnnModle> list) {
    return _isShow
        ? Stack(
            children: [
              Container(
                height: widget.height ?? 37.w,
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  borderRadius: BorderRadius.circular(widget.radius ?? 10.w),
                ),
                padding: widget.padding ??
                    EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.5.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImageView(
                      src: AppImagePath.app_default_icon_marquee,
                      width: 17.w,
                      height: 17.w,
                    ),
                    10.horizontalSpace,
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _onTap(list[currentIndex]),
                        child: ClipRect(
                          child: AnimatedBuilder(
                            animation: _animation,
                            builder: (context, child) {
                              return FractionalTranslation(
                                translation: _animation.value,
                                child: child,
                              );
                            },
                            child: Builder(
                              builder: (context) => Text(
                                "${list[currentIndex].name?.trim()}",
                                style: TextStyle(
                                  fontSize: 14.w,
                                  color: COLOR.color_2853ff,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.visible, // 保证文字可以横向滚动
                                softWrap: false,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    10.horizontalSpace,
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 13.w,
                      color: COLOR.color_2853ff,
                    ).onOpaqueTap(() => _onTap(list[currentIndex])),
                  ],
                ),
              ),
              widget.isHome
                  ? Container(
                      alignment: Alignment.topRight,
                      height: 13,
                      child: ImageView(
                        src: AppImagePath.home_notice_del,
                        width: 13.w,
                        height: 13.w,
                      ).onOpaqueTap(() {
                        _isShow = false;
                        if (widget.onClose != null) widget.onClose!();
                        setState(() {});
                      }),
                    )
                  : const SizedBox.shrink()
            ],
          )
        : Container();
  }

  void _onTap(HomeAnnModle item) {
    jumpExternalURL(item.annJumpUrl??"",adId: item.annId.toString());
  }
}
