
import 'package:todo_sample/core/logger/logger.dart';

import '../../../domain/entity/get_notes_entity.dart';


class NotesApiResp {
  int? id;
  String? title;
  String? description;
  bool? isCompleted;

  NotesApiResp.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['description'];
    description = json['title'];
    isCompleted = json['isCompleted'];
  }


  NotesEntity toEntity() {

    return NotesEntity()
        ..id = id??-1
        ..title = title??"Note $id"
        ..description = description??""
        ..isCompleted = isCompleted??false;
  }

}