


class TodoModel {

  final int id;
  final String title;
  final String description;
  final bool isCompleted;
  bool isSubmitted = false;
  String? errorMessage;

  TodoModel({
    this.id = -1,
    this.title = "",
    this.description = "",
    this.isCompleted = false,
    this.isSubmitted = false,
    this.errorMessage = "",
  });

  TodoModel copyWith({
    int id = -1,
    String? title,
    String? description,
    bool? isCompleted,
    bool isSubmitted = false,
    String? errorMessage,
  }) {
    return TodoModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      isSubmitted: isSubmitted,
      errorMessage: errorMessage,
    );
  }

  @override
  String toString() {
    return 'TodoModel{id: $id, title: $title, description: $description, isCompleted: $isCompleted, isSubmitted: $isSubmitted, errorMessage: $errorMessage}';
  }
}