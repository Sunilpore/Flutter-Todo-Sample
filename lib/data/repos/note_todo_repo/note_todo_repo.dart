import 'package:dartz/dartz.dart';
import 'package:todo_sample/data/parser/get_notes/get_notes_resp.dart';
import 'package:todo_sample/data/repos/base_repo.dart';

import '../../exception/base_error.dart';


abstract class NoteTodoSource with BaseRepository {

  Future<Either<BaseError,List<NotesApiResp>>> updateNote(Map<String, dynamic> request);

}