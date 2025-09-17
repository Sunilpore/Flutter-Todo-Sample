import 'package:todo_sample/presentation/features/todo_model.dart';

class TodoState extends TodoModel {

  TodoState({
    id = -1,
    title = "",
    description = "",
    isCompleted = false,
    isSubmitted = false,
    errorMessage = "",
  }): super(id:id, title: title, description: description, isCompleted: isCompleted,
      isSubmitted: isSubmitted, errorMessage: errorMessage);


  TodoState copyWith({
    int id = -1,
    String? title,
    String? description,
    isCompleted = false,
    isSubmitted = false,
    errorMessage = "",
  }) {

    return TodoState(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted,
      isSubmitted: isSubmitted,
      errorMessage: errorMessage,
    );
  }

  TodoModel toModel(){
    return TodoModel(
        id: id,
        title: title,
        description: description,
        isCompleted: isCompleted,
        isSubmitted: isSubmitted,
        errorMessage: errorMessage);
  }

}