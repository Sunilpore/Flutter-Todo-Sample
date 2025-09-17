

import 'dart:async';

import 'package:flutter/cupertino.dart';


mixin LogUtils {
  // Sample of abstract logging function

  static const logTag = "@HFCtag";
  static const logTagDebug = "@HFClog";
  static const isDebugMode = true;

  static void d(String message,
      {DateTime? time, int? sequenceNumber, int level = 0, String tag = '',
        Zone? zone, Object? error, StackTrace? stackTrace,bool logcatLogs = true, bool logcatApilogs=false
      }) {

    if(!isDebugMode) return;

    if(logcatLogs){
      write(message);
    }
    else if(logcatApilogs){
      writeAPIResponse(message);
    }

  }

  static void write(String text, {bool isError = false}) {
    if(isDebugMode) {
      Future.microtask(() => debugPrint('$logTag $text. isError: [$isError]'));
    }
  }

  static void writeAPIResponse(dynamic message) {
    if(isDebugMode) {
      Future.microtask(() => debugPrint('$logTag Response: [$message]'));
    }

  }

  static void writeAPIResponseCode(String message) {
    if(isDebugMode) {
      Future.microtask(() => debugPrint('$logTag Error: [$message]'));
    }

  }

}