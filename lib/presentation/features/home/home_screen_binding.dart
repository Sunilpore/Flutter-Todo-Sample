
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

import '../../../data/repos/note_todo_repo/note_todo_repo_impl.dart';
import '../../../domain/usecases/get_notes_uc.dart';



class HomeBinding extends Bindings {


  @override
  void dependencies() {

    ///Controller Declaration
    Get.lazyPut(() => GetNotesUC());

    Get.lazyPut(() => NoteTodoSourceImpl());


  }


}
