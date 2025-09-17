import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:todo_sample/data/mapper/resp_mapper.dart';
import 'package:todo_sample/presentation/features/home/controller/todo_list_state.dart';
import 'package:todo_sample/presentation/features/todo_model.dart';

import '../../../../data/parser/get_notes/get_notes_req.dart';
import '../../../../domain/usecases/get_notes_uc.dart';

class TodoListCubit extends Cubit<TodoListState> {

  final _updateNoteUC = Get.put(GetNotesUC());

  var _countId = 0;

  TodoListCubit() : super(const TodoListState()){

    Future.delayed(const Duration(seconds: 2), (){
      updateNote();
      //initList();
    });

  }

  initList(List<TodoModel> todoList){

    var dataList = todoList;
    if(todoList.isEmpty){
      dataList = state.updateSampleList();
    }
    final updatedList = List<TodoModel>.from(state.todos)..addAll(dataList);
    emit(state.copyWith(todos: updatedList));
  }

  int getListCount(){
    final dataList = List<TodoModel>.from(state.todos);
    return dataList.length;
  }

  void updateCountId(int value){
    _countId = value;
  }

  void incrementCountId(){
    _countId++;
  }

  int getLastCountId(){
    return _countId;
  }


  /// Add a new todo
  void addTodo({required int id, required String title, required String description, required bool isCompleted}) {
    final newTodo = TodoModel(title: title, description: description,
        isCompleted: isCompleted, isSubmitted: true);

    final updated = List<TodoModel>.from(state.todos)..add(newTodo);
    emit(state.copyWith(todos: updated));
  }


  /// Add a new todo
  void updateTodo({required int id, required String title, required String description, required bool isCompleted}) {

    final newTodo = TodoModel(id: id, title: title, description: description,
        isCompleted: isCompleted, isSubmitted: true);

    final todoList = List<TodoModel>.from(state.todos);

    var updatedList = todoList.map((item) {
      if(item.id == id){
        return newTodo;
      }
      return item;
    }).toList();

    emit(state.copyWith(todos: updatedList));
  }

  /// Remove a todo
  void removeTodo(int id) {
    final updated = List<TodoModel>.from(state.todos)..removeWhere(( (item) => item.id == id));
    emit(state.copyWith(todos: updated));
  }

  /// Toggle completion
  void toggleTodo(int index) {
    final updated = List<TodoModel>.from(state.todos);
    final todo = updated[index];
    updated[index] = todo.copyWith(isCompleted: !todo.isCompleted);
    emit(state.copyWith(todos: updated));
  }


  void updateNote() {

    final apiReq = NotesApiReq()
      ..requestId = 123;

    _updateNoteUC.build(apiReq).onResponse(
        success: (respList) {

          var todolist = respList.map((item)=> item.toModel()).toList();
          initList(todolist);
          },
        error: (error) {
          ///showError here
          initList([]);
        });
    }


}