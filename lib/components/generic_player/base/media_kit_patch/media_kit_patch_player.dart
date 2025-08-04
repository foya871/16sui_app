import 'package:media_kit/media_kit.dart';
import 'package:universal_platform/universal_platform.dart';

import 'web/player.dart';

class MediaKitPatchPlayer extends Player {
  MediaKitPatchPlayer({super.configuration}) {
    if (UniversalPlatform.isWeb) {
      platform = MediaKitPatchedWebPlayer(
        configuration: platform!.configuration,
      );
    }
  }
}
