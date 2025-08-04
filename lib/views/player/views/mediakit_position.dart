/*
 * @Author: wdz
 * @Date: 2025-06-23 18:55:01
 * @LastEditTime: 2025-06-23 18:55:25
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/views/mediakit_position.dart
 */
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/extensions/duration.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';

/// Material design position indicator.
class MediakitPosition extends StatefulWidget {
  /// Overriden [TextStyle] for the [MediakitPosition].
  final TextStyle? style;
  const MediakitPosition({super.key, this.style});

  @override
  MediakitPositionState createState() => MediakitPositionState();
}

class MediakitPositionState extends State<MediakitPosition> {
  MaterialVideoControlsThemeData _theme(BuildContext context) =>
      FullscreenInheritedWidget.maybeOf(context) == null
          ? MaterialVideoControlsTheme.maybeOf(context)?.normal ??
              kDefaultMaterialVideoControlsThemeData
          : MaterialVideoControlsTheme.maybeOf(context)?.fullscreen ??
              kDefaultMaterialVideoControlsThemeDataFullscreen;

  late Duration position = controller(context).player.state.position;
  late Duration duration = controller(context).player.state.duration;

  final List<StreamSubscription> subscriptions = [];

  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (subscriptions.isEmpty) {
      subscriptions.addAll(
        [
          controller(context).player.stream.position.listen((event) {
            setState(() {
              position = event;
            });
          }),
          controller(context).player.stream.duration.listen((event) {
            setState(() {
              duration = event;
            });
          }),
        ],
      );
    }
  }

  @override
  void dispose() {
    for (final subscription in subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      position.label(reference: duration),
      style: widget.style ??
          TextStyle(
            height: 1.0,
            fontSize: 12.0,
            color: _theme(context).buttonBarButtonColor,
          ),
    );
  }
}
