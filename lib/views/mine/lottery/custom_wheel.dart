import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/utils/logger.dart';

class CustomWheel extends StatefulWidget {
  final List<String> items;
  final double size;
  final String backgroundImage;
  final Widget Function(VoidCallback startSpin) contentBuilder;
  final Future<int> Function() onResult;
  final Function(int) onFinish;

  const CustomWheel({
    super.key,
    required this.items,
    required this.backgroundImage,
    required this.contentBuilder,
    required this.onResult,
    required this.onFinish,
    this.size = 300,
  });

  @override
  State<CustomWheel> createState() => _CustomWheelState();
}

class _CustomWheelState extends State<CustomWheel>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _angle = 0;
  bool _isSpinning = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  void _startSpin() async {
    if (_isSpinning) return;
    _isSpinning = true;

    // 计算每个扇区的角度
    final sweepAngle = 2 * pi / widget.items.length;

    // 初始化并启动持续旋转动画
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _animation = Tween<double>(begin: 0, end: 2 * pi).animate(
      CurvedAnimation(
          parent: _controller, curve: const Cubic(0.0, 0.0, 0.0, 0.0)),
    )..addListener(() {
        setState(() {
          _angle = _animation.value;
        });
      });

    _controller.repeat();
  //延迟两秒
    await Future.delayed(const Duration(seconds: 2));
    // 获取接口结果（期间持续旋转）
    int resultIndex = await widget.onResult();

    _controller.stop();
    _controller.dispose();

    final currentAngle = _angle % (2 * pi);

    // 让目标 index 落在正上方 (π/2)
    final double targetAngle =
        (pi / 2 - (resultIndex + 0.5) * sweepAngle) % (2 * pi);

    // 多转几圈，构造 delta
    const extraSpin = 5 * 2 * pi;
    final double delta = ((extraSpin + targetAngle - currentAngle) % (2 * pi));

    // 重建 controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _animation = Tween<double>(begin: currentAngle, end: delta).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    )..addListener(() {
        setState(() {
          _angle = currentAngle + _animation.value;
        });
      });

    await _controller.forward();

    _isSpinning = false;
    widget.onFinish(resultIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: _angle,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  widget.backgroundImage,
                  width: widget.size,
                  height: widget.size,
                  fit: BoxFit.contain,
                ),
                CustomPaint(
                  size: Size(widget.size, widget.size),
                  painter: WheelPainter(items: widget.items),
                ),
              ],
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: _startSpin,
            child: widget.contentBuilder(_startSpin),
          ),
        ],
      ),
    );
  }
}

class WheelPainter extends CustomPainter {
  final List<String> items;

  WheelPainter({required this.items});

  @override
  void paint(Canvas canvas, Size size) {
    final double radius = size.width / 2;
    final Offset center = Offset(radius, radius);
    final double sweepAngle = 2 * pi / items.length;
    final double textRadius = radius * 0.55;

    final textStyle = TextStyle(color: Colors.white, fontSize: 14.w);

    for (int i = 0; i < items.length; i++) {
      final double startAngle = i * sweepAngle - pi / 2;

      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(startAngle + sweepAngle / 2);

      // 自动换行逻辑（以字符为单位）
      final text = items[i];
      final lines = _splitText(text, maxLineLength: 4);

      final totalHeight = lines.length * (textStyle.fontSize ?? 14);
      double dy = -textRadius - totalHeight / 2;

      for (var line in lines) {
        final tp = TextPainter(
          text: TextSpan(text: line, style: textStyle),
          textDirection: TextDirection.ltr,
        )..layout();

        tp.paint(canvas, Offset(-tp.width / 2, dy));
        dy += (textStyle.fontSize ?? 14);
      }

      canvas.restore();
    }
  }

  List<String> _splitText(String text, {int maxLineLength = 4}) {
    final List<String> lines = [];
    for (var i = 0; i < text.length; i += maxLineLength) {
      lines.add(text.substring(i, (i + maxLineLength).clamp(0, text.length)));
    }
    return lines;
  }

  @override
  bool shouldRepaint(covariant WheelPainter oldDelegate) {
    return oldDelegate.items != items;
  }
}
