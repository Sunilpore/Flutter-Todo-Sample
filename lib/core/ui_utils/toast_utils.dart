

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../res/colors.dart';

class ToastUtils {

  static void showMessage(
      {required BuildContext context,
        required String message,
        Color? fontColor,
        Color? backgroundColor = AppColor.grey900,
        SnackBarBehavior behavior = SnackBarBehavior.fixed,
        Duration duration = const Duration(seconds: 3),
        bool isError = false}) {
    final snackBar = SnackBar(
      content: Text(message,style: TextStyle(color: isError? AppColor.white :fontColor),),
      behavior: behavior,
      backgroundColor: isError ? AppColor.red600 : backgroundColor,
      duration: duration,
    );

    // Find the Scaffold in the Widget tree and use it to show a SnackBar!
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

}