import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/utils/color.dart';

class CountdownTimer extends StatefulWidget {
  const CountdownTimer({
    super.key,
    required this.actEndAt,
  });

  final String actEndAt;

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    final endTime = DateTime.parse(widget.actEndAt).toLocal();
    _updateRemainingTime(endTime);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateRemainingTime(endTime);
    });
  }

  void _updateRemainingTime(DateTime endTime) {
    final now = DateTime.now();
    final difference = endTime.difference(now);

    if (difference.isNegative) {
      _timer?.cancel();
      setState(() {
        _remaining = Duration.zero;
      });
    } else {
      setState(() {
        _remaining = difference;
      });
    }
  }

  String _formatDuration(Duration duration) {
    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    return '$hours : $minutes : $seconds';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '活动时间 ${_formatDuration(_remaining)}',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 13.w,
        ),
      ),
    );
  }
}
