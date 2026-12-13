import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpodexample/model/todo_model.dart'; // the package imported reason is just to regenrated the code of provider.

part 'todo_provider.g.dart';

@riverpod
class Todo extends _$Todo {
  @override
  List<TodoModel> build() {
    return [];
  }

  // addTodo method
  void addTodo(TodoModel todo) {
    state = [todo, ...state];
  }

  //toggle todo check mark or not
  void toggleTodo(int id, bool isCompleted) {
    state = [
      for (final todo in state)
        if (todo.id == id) todo.copyWith(completed: isCompleted) else todo,
    ];
  }
}
