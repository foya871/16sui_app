import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:years_old_16/components/customize_alert.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/image_upload_resp_model.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageComm extends StatefulWidget {
  final int limit;
  final Function(List<String>) success;
  //单张图片限制的最大大小 M为单位
  final int? perPicMaxSize;
  //占位
  final String? placeUrl;

  const ImageComm({
    super.key,
    required this.limit,
    required this.success,
    this.perPicMaxSize,
    this.placeUrl,
  });

  @override
  State createState() => _ImageComm();
}

class _ImageComm extends State<ImageComm> {
  ValueNotifier<bool> hasImg = ValueNotifier(false);

  bool get _hasSizeLimit => (widget.perPicMaxSize ?? 0) > 0;
  int get _perPicSize => (widget.perPicMaxSize ?? 0) * 1024 * 1024;

  Future<ImageUploadRspModel?> imageBack(Uint8List bytes) async {
    ImageUploadRspModel? resp =
        await httpInstance.uploadImage(bytes, (int count, int total) {
      logger.d("$count/$total");
    });
    return resp;
  }

  void getPermission(int limit) async {
    if (!kIsWeb) {
      var status = await Permission.photos.request();
      if (!status.isGranted) {
        status = await Permission.storage.request();
      }
      if (!status.isGranted && !status.isLimited) {
        // ignore: use_build_context_synchronously
        CustomizeAlert(context, title: '去设置授权', submit: '去设置',
            okAction: () async {
          await openAppSettings();
        });
      }
      if (status.isGranted) {
        imageSupBack(limit);
      }
    } else {
      imageSupBack(limit);
    }
  }

  //是否都满足限制条件
  bool allImagePass4Web(List<PlatformFile> list) {
    var pass = true;
    if (_hasSizeLimit) {
      final items =
          list.where((e) => (e.bytes?.length ?? 0) > _perPicSize).toList();
      pass = items.isEmpty;
    }
    return pass;
  }

  //是否都满足限制条件
  bool allImagePass4Native(List<String?> paths) {
    var pass = true;
    if (_hasSizeLimit) {
      final List<Uint8List> bytes =
          paths.map((e) => File(e!).readAsBytesSync()).toList();
      final items = bytes.where((e) => (e.length) > _perPicSize).toList();
      pass = items.isEmpty;
    }
    return pass;
  }

  void imageSupBack(int limit) async {
    List<String> images = [];

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: limit > 1,
      type: FileType.image,
    );
    if (result != null) {
      hasImg.value = true;
      if (kIsWeb) {
        var list = result.files.take(limit).toList();
        final pass = allImagePass4Web(list);
        if (!pass) {
          showToast('单张图片不能大于$_perPicSize}M哟！');
          return;
        }
        SmartDialog.showLoading(msg: '上传中');
        for (var i = 0; i < list.length; i++) {
          var bytes = list[i].bytes;
          try {
            var resp = await imageBack(bytes!);
            images.add(resp!.fileName!);
          } catch (e) {
            var resp = await imageBack(bytes!);
            images.add(resp!.fileName!);
          }
        }
      } else {
        var list = result.paths.take(limit).toList();
        final pass = allImagePass4Native(list);
        if (!pass) {
          showToast('单张图片不能大于$_perPicSize}M哟！');
          return;
        }
        SmartDialog.showLoading(msg: '上传中');
        for (var i = 0; i < list.length; i++) {
          Uint8List lll = await File(list[i]!).readAsBytes();
          try {
            var resp = await imageBack(lll);
            images.add(resp!.fileName!);
          } catch (e) {
            var resp = await imageBack(lll);
            images.add(resp!.fileName!);
          }
        }
      }
    }
    SmartDialog.dismiss();
    if (images.isNotEmpty) {
      EasyToast.show('上传成功');
    }
    hasImg.value = false;
    widget.success(images);
  }

  bool get _hasPlace => widget.placeUrl != null;
  String get _place => widget.placeUrl ?? '';

  void _tapImg() => getPermission(widget.limit);
  @override
  Widget build(BuildContext context) {
    if (_hasPlace) {
      return ImageView(src: _place, width: 35.w, height: 35.w).onTap(_tapImg);
    }

    return ValueListenableBuilder(
        valueListenable: hasImg,
        builder: (context, value, child) {
          if (!value) {
            return Image.asset(AppImagePath.community_comment_pic,
                    width: 24.w, height: 24.w)
                .onTap(_tapImg);
          }
          return SizedBox(
            width: 24.w,
            height: 24.w,
            child: const CircularProgressIndicator(
              strokeWidth: 3,
              backgroundColor: Colors.white,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
            ),
          );
        });
  }

  @override
  void dispose() {
    hasImg.dispose();
    super.dispose();
  }
}
