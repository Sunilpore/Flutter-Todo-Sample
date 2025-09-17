
import 'package:todo_sample/presentation/features/todo_model.dart';


class TodoListState {

  final List<TodoModel> todos;

  const TodoListState({this.todos = const []});

  List<TodoModel> updateSampleList(){

    var dataList = <TodoModel>[];
    dataList.add(TodoModel(id:1, title: "Note 1", description: "Sample data for Note 1", isCompleted: false));
    dataList.add(TodoModel(id:2, title: "Note 2", description: "Sample data for Note 2", isCompleted: true));
    dataList.add(TodoModel(id:3, title: "Note 3", description: "Sample data for Note 3", isCompleted: false));
    return dataList;
  }

  TodoListState copyWith({List<TodoModel>? todos}) {

    return TodoListState(
      todos: todos ?? this.todos,
    );
  }
}