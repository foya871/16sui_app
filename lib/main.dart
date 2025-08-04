/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-06-07 18:00:32
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/main.dart
 */

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:years_old_16/app.dart';
import 'package:years_old_16/app_prepare.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    await Firebase.initializeApp();
  }
  MediaKit.ensureInitialized();
  // FlutterError.onError = (FlutterErrorDetails details) {
  //   final exc = details.exception;
  //   var excDetaitl = exc.toString();
  //
  //   ///  /// The exception. Often this will be an [AssertionError], maybe specifically
  //   /// a [FlutterError]. However, this could be any value at all.
  //   if (exc is FlutterError) {
  //     excDetaitl = exc.message;
  //   } else if (exc is AssertionError) {
  //     excDetaitl = exc.toString();
  //   }
  //   final stack = details.stack.toString();
  // };
  await AppPrepare.init();
  runApp(const MainApp());
}
