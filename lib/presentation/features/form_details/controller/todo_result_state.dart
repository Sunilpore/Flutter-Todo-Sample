import 'package:equatable/equatable.dart';
import '../../../../domain/entity/get_notes_entity.dart';



sealed class TodoResultState extends Equatable {
   const TodoResultState();

  @override
  List<Object> get props => [];
}

class UpdateNoteInitState extends TodoResultState {}

class UpdateNoteLoadingState extends TodoResultState {}

class UpdateNoteSuccessState extends TodoResultState {
  final NotesEntity data;
  const UpdateNoteSuccessState(this.data);

  @override
  List<Object> get props => [data];
}


class UpdateNoteFailureState extends TodoResultState {
  final String message;
  const UpdateNoteFailureState(this.message);

  @override
  List<Object> get props => [message];
}