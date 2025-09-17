import 'package:todo_sample/presentation/features/todo_model.dart';


class NotesEntity {
  int id = -1;
  String title = "";
  String description = "";
  bool isCompleted = false;

  TodoModel toModel(){
    return TodoModel(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted
    );
  }

}