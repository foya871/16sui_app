import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/service/base_repsponse_model.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/community/archive_model.dart';
import 'package:years_old_16/services/user_service.dart';

class UnboxPageController extends GetxController {
  final user = Get.find<UserService>().user;
  final assets = Get.find<UserService>().assets;
  var archive = ArchiveModel.fromJson({}).obs;

  FocusNode focusNode = FocusNode();
  TextEditingController contentEditingController = TextEditingController();
  var defaultText = ''.obs;

  var success = false.obs;

  @override
  void onClose() {
    focusNode.dispose();
    contentEditingController.dispose();
    super.onClose();
  }

  Future<int> userArchive(String type) async {
    try {
      final result = await httpInstance.post<ArchiveModel>(
        url: "user/archive/buy",
        body: {
          'accountNo': contentEditingController.text,
          'type': type,
        },
        complete: ArchiveModel.fromJson,
      );

      if (result != null) {
        archive.value = result;
      }
      success.value = true;
      return 200;
    } catch (e) {
      var code = 0;
      var msg = '';
      if (e is BaseRespModel) {
        code = e.code ?? 0;
        msg = e.msg ?? '';
      }

      return code;
    }
  }
}
