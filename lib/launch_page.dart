import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/services/user_service.dart';

import 'app_prepare.dart';
import 'components/diolog/dialog.dart';
import 'http/service/restart_app_dialog.dart';
import 'components/safe_state.dart';
import 'env/environment_service.dart';
import 'generate/app_image_path.dart';
import 'http/api/api.dart';
import 'http/api/login.dart';
import 'launch_ad_widget.dart';
import 'routes/routes.dart';
import 'services/app_service.dart';
import 'services/storage_service.dart';
import 'utils/color.dart';
import 'utils/logger.dart';
import 'utils/utils.dart';

class LaunchPage extends StatefulWidget {
  const LaunchPage({super.key});

  @override
  State<LaunchPage> createState() => _State();
}

class _State extends SafeState<LaunchPage> {
  String _stepTips = '';
  bool _success = false;
  DateTime? lastPressedAt; //上次点击时间
  DateTime get launchTime => DateTime.now();
  DateTime? loadEndTime; //加载结束时间

  @override
  void initState() {
    _doLoading();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  ///保存sessionId
  Future<void> _updateSessionId() async {
    final localStore = Get.find<StorageService>();
    final didId = localStore.deviceId ?? '';
    if (didId.isNotEmpty) {
      ///保存sessionId
      final t = DateTime.now().millisecondsSinceEpoch;
      final sessionId = '${didId}_$t';
      await localStore.updateappLifeSessionId(sessionId);
    }
  }

  Future<void> _doLoading() async {
    // 检测网络状态
    if (!await _checkNetworkStatus()) {
      await Get.offNamed(Routes.no_net_work);
      RestartAppDialog.show(msg: "没有网络!");
      return;
    }

    // 选线
    if (!await _chooseLine()) {
      RestartAppDialog.show(msg: "选线失败!");
      return;
    }

    ///更新AppLifeSessionId,
    await _updateSessionId();

    ///上报启动 + 上次崩溃事件
    _reportAppLaunchAndLastKilled();
    // 登陆
    if (!await _login()) {
      RestartAppDialog.show(msg: "登陆失败!");
      return;
    }
    final chooseImgLine = await chooseMediaDomain();
    logger.d('chooseImgLine >>>>>> $chooseImgLine');
    //获取广告
    await fecthAllAds();
    // 一些初始化请求
    Get.find<AppService>().sendNetworkInitReq();
    // logger.d('AppService sendReqs status >>> $_');
    //初始化成功了
    setState(() {
      loadEndTime = DateTime.now();
      _success = true;
    });
  }

  ///上报app启动和上次杀死或者崩溃的时间给后台分析
  void _reportAppLaunchAndLastKilled() {
    Api.reportAppEvent(event: AppEvent.app_launch);

    final local = Get.find<StorageService>();
    final appkilledTime = local.appKilledTime ?? '';
    if (appkilledTime.isNotEmpty) {
      ///上报崩溃
      Api.reportAppEvent(
        event: AppEvent.kill_app,
        killTime: appkilledTime,
      ).then((_) {
        local.clearAppKilledTime();
      }).catchError((_) {
        local.clearAppKilledTime();
      });
    }
  }

  Future<bool> _checkNetworkStatus() async {
    if (kIsWeb) return true;
    setState(() {
      _stepTips = '正在检测网络...';
    });
    return Utils.checkNetworkStatus();
  }

  Future<bool> _chooseLine() async {
    if (kIsWeb) return true;
    setState(() {
      _stepTips = '正在选择最佳线路...';
    });
    await AppPrepare.chooseAPILines();
    final ok = Environment.apiLinesOk;
    if (!ok) {
      setState(() {
        _stepTips = '选择线路失败,请检查网络.';
      });
    }
    return ok;
  }

  Future<bool> _login() async {
    setState(() {
      _stepTips = '正在登陆...';
    });
    final localStore = Get.find<StorageService>();
    final token = localStore.token ?? '';
    //本地存储过账号就不用再掉登陆接口了
    if (token.isNotEmpty) {
      ///存储图片域名
      await Get.find<UserService>().updateAPIUserInfo();
      return true;
    }

    final deviceId = localStore.deviceId;
    bool ok = false;
    if (deviceId != null) {
      ok = await login(deviceId);
    }
    if (!ok) {
      setState(() {
        _stepTips = '登陆失败,请检查网络.';
      });
    }
    return ok;
  }

  Widget _buildLoading() => Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.app_default_splash),
            fit: BoxFit.fill,
          ),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImagePath.player_loading, width: 80.w, height: 80.w),
            10.w.verticalSpaceFromWidth,
            Text(
              _stepTips,
              style: TextStyle(color: COLOR.themeSelectedColor, fontSize: 14.w),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: kIsWeb,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;
          // 系统级别导航栈 退出程序
          closeOnConfirm() ? SystemNavigator.pop() : null;
        },
        child: Scaffold(
          body: !_success
              ? _buildLoading()
              : LuanchAdWidget(
                  launchTime: launchTime,
                  loadEndTime: loadEndTime ?? DateTime.now(),
                ),
        ),
      );

  // 返回键退出
  bool closeOnConfirm() {
    DateTime now = DateTime.now();

    // 物理键，两次间隔大于2秒, 退出请求无效
    if (lastPressedAt == null ||
        now.difference(lastPressedAt!) > const Duration(seconds: 2)) {
      lastPressedAt = now;
      showToast('再次返回即可退出');
      return false;
    }
    // 退出请求有效
    lastPressedAt = null;

    return true;
  }
}
