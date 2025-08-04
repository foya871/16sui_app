import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets/styles.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';

class ShortVPPlayspeedSwitch extends StatefulWidget {
  final List<double> speeds;
  final double? currentSpeed;
  final ValueCallback<double>? onChange;

  const ShortVPPlayspeedSwitch({
    required this.speeds,
    this.currentSpeed,
    this.onChange,
    super.key,
  });
  @override
  State createState() => _State();
}

class _State extends State<ShortVPPlayspeedSwitch> {
  late int _currentSpeedIndex;

  @override
  void initState() {
    super.initState();
    _currentSpeedIndex = widget.speeds.indexOf(widget.currentSpeed ?? 1.0);
    if (_currentSpeedIndex == -1) {
      _currentSpeedIndex = 0;
    }
  }

  bool _isSelected(int i) => i == _currentSpeedIndex;

  String _speedText(int i) => '${widget.speeds[i].toStringAsFixed(1)}X';

  Widget _buildSpeedItem(int i) {
    final selected = _isSelected(i);
    return Container(
      decoration: BoxDecoration(
        color: selected ? COLOR.color_f50d4b : null,
        borderRadius: Styles.borderRadius.all(3.w),
      ),
      width: 42.w,
      height: 28.w,
      alignment: Alignment.center,
      child: Text(
        _speedText(i),
        style: TextStyle(
          color: selected ? COLOR.white : COLOR.color_666666,
          fontSize: 13.w,
          fontWeight: FontWeight.w500,
        ),
      ),
    ).onOpaqueTap(() {
      if (selected) return;
      setState(() {
        _currentSpeedIndex = i;
      });
      widget.onChange?.call(widget.speeds[i]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_EEEEEE.withValues(alpha: 0.5),
        borderRadius: Styles.borderRadius.all(4.w),
      ),
      height: 30.w,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: widget.speeds
            .mapIndexed(
              (i, _) => _buildSpeedItem(i),
            )
            .toList(),
      ),
    );
  }
}
