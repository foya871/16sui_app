import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/upload/upload_enum.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/permissions_utils.dart';

import '../../../components/upload/upload_model.dart';
import '../../../components/upload/upload_utils.dart';

class EditPageController extends GetxController {
  final userService = Get.find<UserService>();

  ///
  TextEditingController userNameController = TextEditingController();
  TextEditingController ageController = TextEditingController();

  // TextEditingController tagController = TextEditingController();

  ///
  var userAvatar = "".obs;
  var userName = "".obs;
  var userSex = 0.obs;
  var userAge = "".obs;
  var tag = "交友、线下等".obs;
  var cityName = "请选择城市".obs;
  var cityCode = "".obs;
  RxList<String> tags = <String>[].obs;

  List<Tuple4<String, String, String, String>> provincesCity =
      <Tuple4<String, String, String, String>>[].obs;

  @override
  void onInit() {
    userAvatar.value = userService.user.logo ?? "";
    userNameController.text = userService.user.nickName ?? "";
    userSex.value = userService.user.gender ?? 0;
    ageController.text =
        (userService.user.age ?? 1) <= 1 ? "1" : '${userService.user.age}';
    tags.value = userService.user.tags ?? [];
    if (tags.isNotEmpty) {
      tag.value = "";
      for (var element in tags) {
        if (element.isNotEmpty) {
          tag.value = "${tag.value} $element";
        }
      }
    } else {
      tag.value = "交友、线下等";
    }
    // tagController.text = userService.user.personSign ?? "";
    super.onInit();
    cityName.value = userService.user.cityName ?? "请选择城市";
  }

  @override
  void onReady() {
    super.onReady();
    getProvincesCityData();
  }

  getProvincesCityData() {
    Api.getProvincesCityData().then((response) {
      if (response != null) {
        response.listRegion?.forEach((response) {
          provincesCity.add(Tuple4(
            response.parentCode ?? "",
            response.parentName ?? "",
            response.code ?? "",
            response.name ?? "",
          ));
        });
      }
    });
  }

  uploadAvatar() async {
    final status = await PermissionsUtils.requestPhotosPermission();
    if (!status) {
      return;
    }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null) {
      Uint8List bytes = kIsWeb
          ? result.files[0].bytes!
          : await File(result.paths[0]!).readAsBytes();
      final suffix = (result.files[0].name).split('.').last;
      UploadModel model = UploadModel(
        type: UploadType.image,
        path: "",
        status: UploadStatus.queuing,
        progress: 0,
        originBytes: bytes,
        thumbnailImage: bytes,
        fileSuffix: suffix,
      );

      LoadingView.singleton.wrapWidget(
          context: Get.context!,
          asyncFunction: () async {
            final result = await UploadUtils.uploadImage(model, (progress) {});
            if (result != null) {
              userAvatar.value = result.path;
              model.status = UploadStatus.success;
            }
          });
    }
  }

  save() {
    userName.value = userNameController.text.trim();
    userAge.value = ageController.text.trim();
    if ((userAge.value.isNotEmpty && int.parse(userAge.value) < 1) ||
        userAge.value.isNotEmpty && int.parse(userAge.value) > 100) {
      showToast("请输入正确的年龄:1-100");
      return;
    }
    // tag.value = tagController.text.trim();
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.modifyInfo(
            logo: userAvatar.value,
            nickName: userName.value,
            gender: userSex.value,
            age: userAge.value,
            personSign: tag.value,
            code: cityCode.value,
            tag: tags.value,
          ).then((response) {
            if (response) {
              userService.updateAPIUserInfo();
              Get.back();
            }
          });
        });
  }
}
