import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:todo_sample/data/parser/get_notes/get_notes_req.dart';
import 'package:todo_sample/data/repos/note_todo_repo/note_todo_repo_impl.dart';

import '../../data/exception/base_error.dart';
import '../entity/get_notes_entity.dart';
import 'base_usecase.dart';



class GetNotesUC with BaseUseCase <List<NotesEntity>, NotesApiReq> {

  final _repository = Get.put(NoteTodoSourceImpl());

  @override
  Future<Either<BaseError, List<NotesEntity>>> build(NotesApiReq params) {

    return handleMapperData(response: _repository.updateNote(params.toJson()),
        callback: (respParser) {

          respParser.shuffle(Random());
          var filteredList = respParser.take(3);

          return filteredList.map((item)=> item.toEntity()).toList();
        } );
  }

}