import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_sample/core/ui_utils/toast_utils.dart';
import 'package:todo_sample/presentation/features/todo_model.dart';

import '../../../core/res/colors.dart';
import '../../../core/res/dimens.dart';
import '../../../core/res/strings.dart';
import '../../base/base_sl_widget.dart';
import '../../route/app_route.dart';
import 'controller/todo_list_cubit.dart';
import 'controller/todo_list_state.dart';



class HomeScreen extends BaseSLWidget {

  HomeScreen({super.key});

  @override
  initComponent() {

  }

  @override
  onBinding() {

  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BlocProvider(
      create: (_)=> TodoListCubit(),
      child: HomeScreenView(),);
  }

}


class HomeScreenView extends BaseSLWidget {

  @override
  initComponent() {

  }

  @override
  onBinding() {

  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    var listCount = BlocProvider.of<TodoListCubit>(context).getListCount();
    BlocProvider.of<TodoListCubit>(context).updateCountId(listCount);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStringRes.myTodos),
      ),
      body: BlocBuilder<TodoListCubit, TodoListState>(
        builder: (context, state) {

          if (state.todos.isEmpty) {
            return const Center(
              child: Text(AppStringRes.txtNoTodosInstruction),
            );
          }
          return ListView.builder(
            itemCount: state.todos.length,
            itemBuilder: (context, index) {

              final todo = state.todos[index];
              return Dismissible(

                key: Key(todo.id.toString()), // make sure id is unique
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  color: Colors.red,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),

                confirmDismiss: (direction) async {
                  return await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text(AppStringRes.confirmDelete),
                        content: Text("Are you sure you want to delete '${todo.title}'?"),
                        actions: [
                          TextButton(
                            onPressed: () => mNav.back(result: false),
                            child: const Text(AppStringRes.txtCancel),
                          ),
                          ElevatedButton(
                            onPressed: () => mNav.back(result: true),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                            child: const Text(AppStringRes.txtDelete, style: TextStyle(color: Colors.white),),
                          ),
                        ],
                      );
                    },
                  );
                },

                onDismissed: (_) {
                  context.read<TodoListCubit>().removeTodo(todo.id);
                  ToastUtils.showMessage(context: context, message: "Deleted: ${todo.title}");
                },

                child: InkWell(
                  onTap: () async {

                    var argData = {
                      RouteArgKeys.todoMdl:todo,
                      RouteArgKeys.id:todo.id,
                      RouteArgKeys.isNewTodo: false,
                    };

                    final result = await mNav.navigateToTodoForm(argData);

                    if (result != null && result is Map<String, dynamic>) {

                      if(result.containsKey(RouteArgKeys.todoMdl) && result[RouteArgKeys.todoMdl] is TodoModel){
                        var todoMdl = result[RouteArgKeys.todoMdl] as TodoModel;
                        context
                            .read<TodoListCubit>()
                            ..incrementCountId()
                            ..updateTodo(id: todoMdl.id, title: todoMdl.title, description: todoMdl.description,
                            isCompleted: todoMdl.isCompleted);

                      }
                    }
                  },
                  child: Card(
                    shadowColor: todo.isCompleted?AppColor.green600:AppColor.grey600,
                    margin: const EdgeInsets.symmetric(
                        horizontal: Dimens.width12, vertical: Dimens.height6),
                    child: ListTile(
                      title: Text(todo.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      trailing: Text(todo.isCompleted?AppStringRes.txtCompleted:AppStringRes.txtPending,
                        style: TextStyle(color: todo.isCompleted?AppColor.green900:AppColor.grey600)),
                      subtitle: Text(todo.description,
                        maxLines: 1,
                        style: TextStyle(),
                        overflow: TextOverflow.ellipsis,),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigate to AddTodoPage

          final lastCount  = context.read<TodoListCubit>().getListCount();

          var argData = {
            RouteArgKeys.isNewTodo: true,
            RouteArgKeys.id: (lastCount+1),
          };

          final result = await mNav.navigateToTodoForm(argData);

          if (result != null && result is Map<String, dynamic>) {

            if(result.containsKey(RouteArgKeys.todoMdl) && result[RouteArgKeys.todoMdl] is TodoModel){
               var todoMdl = result[RouteArgKeys.todoMdl] as TodoModel;
               context
                   .read<TodoListCubit>()
                   ..incrementCountId()
                   ..addTodo(id: todoMdl.id, title: todoMdl.title, description: todoMdl.description,
                    isCompleted: todoMdl.isCompleted);
            }
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }



}

