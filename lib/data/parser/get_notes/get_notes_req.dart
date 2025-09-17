

import 'package:todo_sample/core/extension_utils/ext_utils.dart';

class NotesApiReq {
  int? requestId;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};

    data['requestId'] = requestId;

    data.removeNullParams();
    return data;
  }

}