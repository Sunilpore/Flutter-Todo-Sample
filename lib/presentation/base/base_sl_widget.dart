import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../core/logger/logger.dart';
import '../route/navigation/navigator.dart';
import 'base_modifier.dart';


abstract class BaseSLWidget extends StatelessWidget with BaseAbstract {

  BaseSLWidget({super.key, bool isSSKeyEnable = false}) {

    initComponent();
    onBinding();
  }

  //--------------------------------------------------//
  ///Initialize variables

  final mNav = Get.put(NavigatorUtils());
  BuildContext? _buildContext;
  //--------------------------------------------------------------------------//

  @override
  Widget build(BuildContext context) {
    LogUtils.d("sl_parent_auth");
    _buildContext = context;
    return const SizedBox();
  }

  //--------------------------------------------------------------------------//
  ///methods, getter, setter
  BuildContext? get getContext => _buildContext;

}