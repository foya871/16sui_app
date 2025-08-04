import 'package:hive_ce/hive.dart';
import 'package:path/path.dart' as p;
import 'package:years_old_16/model/community/community_model.dart';

import '../../env/environment_service.dart';
import '../../model/play/video_detail_model.dart';
import '../../model/video_base_model.dart';
import '../enum.dart';
import '../utils.dart';
import 'm3u8_download_record_state.dart';

class M3u8DownloadRecord extends HiveObject {
  DateTime createdAt;
  int videoId;
  int playTime;
  String videoUrl;
  String authKey;
  String cover;
  String title;
  VideoTypeEnum videoType;
  double price;
  String filenameWithoutExtension;
  M3u8DownloadRecordState state;
  String stateDesc;
  String id;
  String downloadFilepath;
  int watchNum;
  // @HiveField(15)
  // int likeNum;

  M3u8DownloadRecord({
    required this.videoId,
    this.playTime = 0,
    required this.videoUrl,
    required this.authKey,
    required this.cover,
    this.title = '',
    required this.videoType,
    this.price = 0.0,
    required this.state,
    this.stateDesc = '',
    required this.id,
    required this.downloadFilepath,
    required this.watchNum,
    this.filenameWithoutExtension = '',
  }) : createdAt = DateTime.now();

  bool get isWaiting => M3u8DownloadRecordStateEnum.isWaiting(state);
  bool get isSuccess => M3u8DownloadRecordStateEnum.isSuccess(state);
  bool get isError => M3u8DownloadRecordStateEnum.isError(state);
  bool get isCancel => M3u8DownloadRecordStateEnum.isCancel(state);
  bool get isFininshed => M3u8DownloadRecordStateEnum.isFinished(state);

  String getFilenameWithoutExtension() {
    if (filenameWithoutExtension.isNotEmpty) return filenameWithoutExtension;
    if (title.isNotEmpty == true) {
      final basename = p.basenameWithoutExtension(title);
      const nameLenMax = 150;
      if (basename.length > nameLenMax) {
        return basename.substring(0, nameLenMax);
      }
      return basename;
    }
    return Utils.md5String(videoUrl);
  }

  Uri? get fullUrl =>
      Uri.parse("${Environment.kbaseAPI}m3u8/decode/by/id?videoId=$videoId");

  M3u8DownloadRecord.videoDetail(VideoDetail detail,
      {this.filenameWithoutExtension = ''})
      : createdAt = DateTime.now(),
        videoId = detail.videoId!,
        playTime = detail.playTime!,
        videoUrl = detail.videoUrl!,
        authKey = '',
        cover = detail.hCover,
        title = detail.title!,
        videoType = detail.videoType!,
        price = detail.price!,
        id = '',
        state = M3u8DownloadRecordStateEnum.waiting,
        stateDesc = '',
        downloadFilepath = '',
        watchNum = detail.watchNum!;

  M3u8DownloadRecord.videoBase(VideoBaseModel base,
      {this.filenameWithoutExtension = ''})
      : createdAt = DateTime.now(),
        videoId = base.videoId!,
        playTime = base.playTime!,
        videoUrl = base.videoUrl!,
        authKey = '',
        cover = base.hCover,
        title = base.title!,
        videoType = base.videoType!,
        price = base.price!,
        id = '',
        state = M3u8DownloadRecordStateEnum.waiting,
        stateDesc = '',
        downloadFilepath = '',
        watchNum = base.watchNum!;

  M3u8DownloadRecord.communityDetail(CommunityModel detail,
      {this.filenameWithoutExtension = ''})
      : createdAt = DateTime.now(),
        videoId = detail.dynamicId!,
        playTime = detail.videoContent!.video!.playTime!,
        videoUrl = detail.videoContent!.video!.playPath,
        authKey = '',
        cover = detail.coverImg,
        title = detail.title ?? '',
        videoType = detail.dynamicMark!,
        price = detail.price!,
        id = '',
        state = M3u8DownloadRecordStateEnum.waiting,
        stateDesc = '',
        downloadFilepath = '',
        watchNum = detail.watchNum ?? 0;
}
