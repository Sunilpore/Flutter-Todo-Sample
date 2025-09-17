import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:todo_sample/core/extension_utils/ext_utils.dart';
import 'package:todo_sample/core/logger/logger.dart';
import 'package:todo_sample/data/mapper/resp_mapper.dart';
import 'package:todo_sample/presentation/features/form_details/controller/todo_state.dart';
import 'package:todo_sample/presentation/features/todo_model.dart';


import '../../../../domain/usecases/get_notes_uc.dart';


class TodoCubit extends Cubit<TodoState> {

  TodoCubit(TodoModel? mdl): super(TodoState()){
    mapTodoModel(mdl);
  }

  void mapTodoModel(TodoModel? mdl){
    LogUtils.d("mapTodoModel_mdl:${mdl.toString()}");
    mdl?.let(it: (it){
      emit(state.copyWith(
          id: it.id,
          title: it.title,
          description: it.description,
          isCompleted: it.isCompleted,
          isSubmitted: it.isSubmitted,
      ));
    });

  }

  void updateId(int id) {
    emit(state.copyWith(id: id));
  }

  void updateTitle(String title) {
    emit(state.copyWith(title: title));
  }

  void updateDescription(String description) {
    emit(state.copyWith(description: description));
  }

  void toggleCompleted(bool value) {
    emit(state.copyWith(isCompleted: value));
  }

  void toggleSubmitted(bool value) {
    emit(state.copyWith(isSubmitted: value));
  }

  void submitTodo(int id) {

    final title = state.title;
    final description = state.description;
    final isCompleted = state.isCompleted;

    if (title.isEmpty) {
      emit(state.copyWith(errorMessage: "Title cannot be empty"));
      return;
    }
    if (description.isEmpty) {
      emit(state.copyWith(errorMessage: "Description cannot be empty"));
      return;
    }
    else {
      emit(state.copyWith(id:id, title: title, description: description,
          isSubmitted: true, isCompleted: isCompleted, errorMessage: null));
    }
  }


}
