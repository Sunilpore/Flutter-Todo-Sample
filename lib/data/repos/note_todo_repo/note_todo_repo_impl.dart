import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:todo_sample/data/api/api_manager.dart';

import 'package:todo_sample/data/exception/base_error.dart';
import 'package:todo_sample/data/parser/get_notes/get_notes_resp.dart';


import '../../api/api_config.dart';
import '../../api/api_urls.dart';
import 'note_todo_repo.dart';

class NoteTodoSourceImpl extends NoteTodoSource {

  final _apiManager = Get.put(ApiManager());


  @override
  Future<Either<BaseError, List<NotesApiResp>>> updateNote(Map<String, dynamic> request) async {

    var resp = await _apiManager.requestApi(method: MethodType.get, endUrl: ApiEndUrls.getTodolist, reqParams: request);

    return handleResponseCallback(inputType: resp,
        callback: (output) {
          if(output is List<dynamic>){
            return output.map((json) => NotesApiResp.fromJson(json)).toList();
          } else {
            return <NotesApiResp>[];
          }
    });
  }


}