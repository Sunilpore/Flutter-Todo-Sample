import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../app_route.dart';


class NavigatorUtils {

  void navigateToHomeScreen() {
    Get.toNamed(AppRouteKeys.homeRoute);
  }

  Future<dynamic> navigateToTodoForm([Map<String, dynamic>? argData]) async {
    dynamic result = await Get.toNamed(AppRouteKeys.formDetails, arguments: argData);
    return result;
  }

  void close({required BuildContext context, }) {
    Navigator.of(context).pop();
  }

  void back({dynamic result}){
    Get.back(result: result);
  }

  void closeScreen({int screens = 1}) {
    Get.close(screens);
  }

}