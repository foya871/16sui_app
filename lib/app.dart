import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:years_old_16/services/storage_service.dart';

import 'assets/styles.dart';
import 'http/api/api.dart';
import 'routes/pages.dart';
import 'routes/routes.dart';
import 'services/user_service.dart';
import 'utils/color.dart';
import 'utils/logger.dart';
import 'views/main/controllers/main_controller.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});
  @override
  MainAppState createState() => MainAppState();
}

class MainAppState extends State<MainApp> with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    logger.d('lifeCircle state >>>>${state.name}');
    if (state == AppLifecycleState.paused) {
      // App 进入后台
      Api.reportAppEvent(event: AppEvent.background_run);
    } else if (state == AppLifecycleState.resumed) {
      // App 回到前台
      Api.reportAppEvent(event: AppEvent.background_2_active);
    } else if (state == AppLifecycleState.detached) {
      // App 进程可能被杀死（不完全可靠）
      final local = Get.find<StorageService>();
      final t = DateTime.now().millisecondsSinceEpoch;
      local.updateAppKilledTime('$t');
    }
  }

  @override
  Widget build(BuildContext context) {
    ///入口路由
    const entranceRoute = Routes.launch;
    const defaultTextStyle = TextStyle(color: COLOR.primaryText);
    return ScreenUtilInit(
      designSize: const Size(375, 690),
      child: ToastificationWrapper(
        child: GetMaterialApp(
          theme: ThemeData(
            primaryColor: COLOR.themColor,
            scaffoldBackgroundColor: COLOR.scaffoldBg,
            textTheme: const TextTheme(
              displayLarge: defaultTextStyle,
              displayMedium: defaultTextStyle,
              displaySmall: defaultTextStyle,
              headlineLarge: defaultTextStyle,
              headlineMedium: defaultTextStyle,
              headlineSmall: defaultTextStyle,
              titleLarge: defaultTextStyle,
              titleMedium: defaultTextStyle,
              titleSmall: defaultTextStyle,
              bodyLarge: defaultTextStyle,
              bodyMedium: defaultTextStyle,
              bodySmall: defaultTextStyle,
              labelLarge: defaultTextStyle,
              labelMedium: defaultTextStyle,
              labelSmall: defaultTextStyle,
            ),
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: COLOR.themeSelectedColor, // 光标颜色
            ),
            appBarTheme: AppBarTheme(
              centerTitle: true,
              scrolledUnderElevation: 0.0,
              backgroundColor: COLOR.transparent,
              titleTextStyle: const TextStyle(
                fontSize: 18,
                color: COLOR.black,
                fontWeight: FontWeight.w500,
              ),
              elevation: 0,
              iconTheme: const IconThemeData(color: COLOR.black),
              surfaceTintColor: COLOR.hexColor('#ffffff'),
              actionsIconTheme:
                  IconThemeData(color: Styles.color.appBarIconColor),
              toolbarTextStyle: TextStyle(color: Styles.color.primaryText),
              systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: Brightness.dark,
                  statusBarBrightness: Brightness.light,
                  systemNavigationBarColor: Colors.transparent,
                  systemNavigationBarIconBrightness: Brightness.dark),
            ),
            sliderTheme: const SliderThemeData(
              trackHeight: 6,
              disabledActiveTrackColor: COLOR.color_393939,
              disabledInactiveTrackColor: COLOR.color_393939,
              disabledThumbColor: COLOR.white,
              thumbColor: COLOR.white,
              disabledSecondaryActiveTrackColor: COLOR.color_393939,
              inactiveTrackColor: COLOR.color_393939,
              activeTickMarkColor: COLOR.color_B93FFF,
              activeTrackColor: COLOR.color_B93FFF,
            ),
          ),
          initialRoute: entranceRoute,
          getPages: Pages.pages,
          navigatorObservers: [
            CustomNavigatorObserver(),
            PageObserver(),
          ],
          builder: (context, child) {
            return FlutterSmartDialog(child: child);
          },
        ),
      ),
    );
  }
}

class CustomNavigatorObserver extends NavigatorObserver {
  @override
  void didPop(Route route, Route? previousRoute) {
    MainController? mainvc;
    try {
      // web页面刷新会丢失MainController
      mainvc = Get.find<MainController>();
    } catch (e) {
      logger.i(
          'didPop route:${route.settings.name},prev:${previousRoute?.settings.name}, $e');
    }

    final playName = previousRoute?.settings.name ?? '';
    final isLand =
        MediaQuery.of(Get.context!).orientation == Orientation.landscape;
    final isVideo = playName.startsWith(Routes.videoplay) ||
        playName.startsWith(Routes.commonplayer);
    if (isVideo && isLand && !kIsWeb) {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    }
    final index = mainvc?.currentIndex.value;
    if (index == MainController.mine &&
        previousRoute != null &&
        (previousRoute.settings.name ?? '').startsWith("/home/")) {
      Get.find<UserService>().updateAll();
    }
    super.didPop(route, previousRoute);
  }
}

class PageObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    String routeName = route.settings.name ?? '';
    if (routeName.contains('?')) {
      routeName = routeName.split('?').first;
    }
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    String routeName = route.settings.name ?? '';
    if (routeName.contains('?')) {
      routeName = routeName.split('?').first;
    }
    super.didPop(route, previousRoute);
  }
}
