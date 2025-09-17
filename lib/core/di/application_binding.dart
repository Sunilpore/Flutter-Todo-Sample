import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../../data/api/api_manager.dart';

class ApplicationBindings extends Bindings {

  @override
  void dependencies() {

    ///[Api Manager Declaration]
    Get.put(() => ApiManager(), permanent: true);



  }


}