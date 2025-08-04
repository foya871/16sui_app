import 'dart:typed_data';

import 'package:media_kit/media_kit.dart';

import 'media_kit_patch_player.dart';

class MediaKitPatchSafePlayer extends MediaKitPatchPlayer {
  MediaKitPatchSafePlayer({super.configuration});
  bool _disposed = false;

  @override
  Future<void> open(Playable playable, {bool play = true}) async {
    if (_disposed) return;
    return super.open(playable, play: play);
  }

  @override
  Future<void> stop() async {
    if (_disposed) return;
    return super.stop();
  }

  @override
  Future<void> play() async {
    if (_disposed) return;
    return super.play();
  }

  @override
  Future<void> pause() async {
    if (_disposed) return;
    return super.pause();
  }

  @override
  Future<void> playOrPause() async {
    if (_disposed) return;
    return super.playOrPause();
  }

  @override
  Future<void> add(Media media) async {
    if (_disposed) return;
    return super.add(media);
  }

  @override
  Future<void> remove(int index) async {
    if (_disposed) return;
    return super.remove(index);
  }

  @override
  Future<void> next() async {
    if (_disposed) return;
    return super.next();
  }

  @override
  Future<void> previous() async {
    if (_disposed) return;
    return super.previous();
  }

  @override
  Future<void> jump(int index) async {
    if (_disposed) return;
    return super.jump(index);
  }

  @override
  Future<void> move(int from, int to) async {
    if (_disposed) return;
    return super.move(from, to);
  }

  @override
  Future<void> seek(Duration duration) async {
    if (_disposed) return;
    return super.seek(duration);
  }

  @override
  Future<void> setPlaylistMode(PlaylistMode playlistMode) async {
    if (_disposed) return;
    return super.setPlaylistMode(playlistMode);
  }

  @override
  Future<void> setVolume(double volume) async {
    if (_disposed) return;
    return super.setVolume(volume);
  }

  @override
  Future<void> setRate(double rate) async {
    if (_disposed) return;
    return super.setRate(rate);
  }

  @override
  Future<void> setPitch(double pitch) async {
    if (_disposed) return;
    return super.setPitch(pitch);
  }

  @override
  Future<void> setShuffle(bool shuffle) async {
    if (_disposed) return;
    return super.setShuffle(shuffle);
  }

  @override
  Future<void> setAudioDevice(AudioDevice audioDevice) async {
    if (_disposed) return;
    return super.setAudioDevice(audioDevice);
  }

  @override
  Future<void> setVideoTrack(VideoTrack track) async {
    if (_disposed) return;
    return super.setVideoTrack(track);
  }

  @override
  Future<void> setAudioTrack(AudioTrack track) async {
    if (_disposed) return;
    return super.setAudioTrack(track);
  }

  @override
  Future<void> setSubtitleTrack(SubtitleTrack track) async {
    if (_disposed) return;
    return super.setSubtitleTrack(track);
  }

  @override
  Future<Uint8List?> screenshot(
      {String? format = 'image/jpeg',
      bool includeLibassSubtitles = false}) async {
    if (_disposed) return null;
    return super.screenshot(
        format: format, includeLibassSubtitles: includeLibassSubtitles);
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    return super.dispose();
  }
}
