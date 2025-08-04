import 'package:media_kit/src/player/web/player/real.dart';

class MediaKitPatchedWebPlayer extends WebPlayer {
  MediaKitPatchedWebPlayer({required super.configuration});

  @override
  Future<void> setVolume(double volume, {bool synchronized = true}) async {
    await super.setVolume(volume, synchronized: synchronized);
    if (volume == 0 && !element.muted) {
      element.muted = true;
    }
  }
}
