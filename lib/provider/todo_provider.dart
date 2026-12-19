import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpodexample/model/todo_model.dart'; // the package imported reason is just to regenrated the code of provider.

part 'todo_provider.g.dart';

@riverpod
class Todo extends _$Todo {
  @override
  // show as a state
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
  void removeTodo(int id){
    state = state.where((todo) => todo.id != id).toList();
    // where is refer the means the curent id is me ha kiya nhi ha ?
    // (todo) => todo.id != id (Keep every Todo whose ID is NOT equal to the ID I want to remove)
  }
}
