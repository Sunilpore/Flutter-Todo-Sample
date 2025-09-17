import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:todo_sample/core/extension_utils/ext_utils.dart';
import 'package:todo_sample/core/logger/logger.dart';
import 'package:todo_sample/core/res/strings.dart';
import 'package:todo_sample/core/ui_utils/toast_utils.dart';
import 'package:todo_sample/presentation/features/todo_model.dart';

import '../../../core/res/dimens.dart';
import '../../base/base_sl_widget.dart';
import '../../route/app_route.dart';
import 'controller/todo_cubit.dart';
import 'controller/todo_state.dart';


class FormDetailScreen extends BaseSLWidget {
  int id = -1;
  bool isNewTodo = true;
  TodoModel? todoMdl;

   FormDetailScreen({super.key});

  @override
  initComponent() {
    ///Assign arguments here
    if (Get.arguments != null) {

      if (Get.arguments[RouteArgKeys.id] != null) {
        id = Get.arguments[RouteArgKeys.id];
        LogUtils.d("FormDetailScreen: id:${id}");
      }

      if (Get.arguments[RouteArgKeys.isNewTodo] != null) {
        isNewTodo = Get.arguments[RouteArgKeys.isNewTodo];
        LogUtils.d("FormDetailScreen: isNew:${isNewTodo}");
      }

      if (Get.arguments[RouteArgKeys.todoMdl] != null) {
        todoMdl = Get.arguments[RouteArgKeys.todoMdl];
        LogUtils.d("FormDetailScreen: todoState:${todoMdl.toString()}");
      }

    }
  }

  @override
  onBinding() {
     ///Bind data here
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoCubit(todoMdl),   // provide here
      child: _FormDetailView(id: id, isNewTodo: isNewTodo, todoMdl: todoMdl,),     // move UI to a separate widget
    );
  }

}



class _FormDetailView extends BaseSLWidget {


  int id = -1;
  bool isNewTodo = false;
  TodoModel? todoMdl;

  _FormDetailView({this.id = -1, this.isNewTodo = true, this.todoMdl, super.key}){}

  @override
  initComponent() {
  }

  @override
  onBinding() {
  }


  @override
  Widget build(BuildContext context) {
    super.build(context);

    final titleCntrl = TextEditingController(text: todoMdl?.title ?? "");
    final descCntrl = TextEditingController(text: todoMdl?.description ?? "");

    return Scaffold(
      appBar: AppBar(title: const Text(AppStringRes.txtAddTodo)),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(Dimens.padding16),
          child: BlocListener<TodoCubit, TodoState>(
            listenWhen: (previous, current) =>
            previous.isCompleted != current.isCompleted,
            listener: (context, state) {
              if (state.isCompleted) {
                ToastUtils.showMessage(context: context, message: "Mark Completed: ${state.title}");
              }
            },
            child: Column(
              children: [
                BlocBuilder<TodoCubit, TodoState>(
                  buildWhen: (previous, current) =>
                  previous.title != current.title,
                  builder: (context, state) {
                    return TextField(
                      controller: titleCntrl,
                      decoration: const InputDecoration(
                        labelText: AppStringRes.txtTitle,
                        border: OutlineInputBorder(),
                      ),
                      maxLength: 30,
                      onChanged: (value) =>
                          context.read<TodoCubit>().updateTitle(value),
                    );
                  },
                ),

                const SizedBox(height: Dimens.height16),

                BlocBuilder<TodoCubit, TodoState>(
                  buildWhen: (previous, current) =>
                  previous.description != current.description,
                  builder: (context, state) {
                    return TextField(
                      controller: descCntrl,
                      decoration: const InputDecoration(
                        labelText: AppStringRes.txtDescription,
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 5,
                      maxLength: 400,
                      onChanged: (value) =>
                          context.read<TodoCubit>().updateDescription(value),
                    );
                  },
                ),
                const SizedBox(height: Dimens.height20),

                // isCompleted/Pending toggle
                BlocBuilder<TodoCubit, TodoState>(
                  buildWhen: (previous, current) =>
                  previous.isCompleted != current.isCompleted,
                  builder: (context, state) {
                    return SwitchListTile(
                      title: const Text(AppStringRes.txtTaskStatus),
                      value: state.isCompleted,
                      onChanged: (value) =>
                          context.read<TodoCubit>().toggleCompleted(value),
                    );
                  },
                ),

                const SizedBox(height: Dimens.height20),

                BlocListener<TodoCubit, TodoState>(
                  listenWhen: (previous, current) =>
                  previous.errorMessage != current.errorMessage ||
                      previous.isSubmitted != current.isSubmitted,

                  listener: (context, state) {
                    LogUtils.d("block_listen_on_submit... msg:${state.errorMessage}");

                    if (!state.errorMessage.isNullOrEmpty) {
                      ToastUtils.showMessage(context: context, message: state.errorMessage!);
                    } else if (state.isSubmitted) {
                      if(isNewTodo){
                        ToastUtils.showMessage(context: context, message: "Note added successfully");
                      } else {
                        ToastUtils.showMessage(context: context, message: "Note updated successfully");
                      }

                      var mdl = state.toModel();
                      var argData = {
                        RouteArgKeys.isNewTodo: isNewTodo,
                        RouteArgKeys.todoMdl: mdl,
                      };
                      mNav.back(result: argData); //Go back to home screen
                    }
                  },

                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<TodoCubit>().submitTodo(id);
                      },
                      child: const Text("Submit"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
