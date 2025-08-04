import 'dart:async';

import 'package:flutter/material.dart';

class DebounceClick {
  DebounceClick({required this.milliseconds});

  final int milliseconds;
  Timer? _timer;
  bool _isFirstCall = true;

  void run(VoidCallback action) {
    if (_isFirstCall) {
      action();
      _isFirstCall = false;
      return;
    }

    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), () {
      action();
      _isFirstCall = true;
    });
  }

  void dispose() {
    _timer?.cancel();
    _timer = null;
    _isFirstCall = true;
  }
}
