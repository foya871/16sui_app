import 'package:hive_ce/hive.dart';

import '../utils/m3u8_download/m3u8_download_record.dart';
import '../zim/im_conversation_model.dart';
import '../zim/im_message_model.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<M3u8DownloadRecord>(),
  AdapterSpec<IMConversationModel>(),
  AdapterSpec<IMMessageModel>(),
  AdapterSpec<IMUserModel>(),
])
// Annotations must be on some element
// ignore: unused_element
void _() {}
