import 'package:bloc/bloc.dart';
import 'package:todo_app_bloc_sqflite/bloc/todo_bloc_event.dart';
import 'package:todo_app_bloc_sqflite/bloc/todo_bloc_state.dart';
import 'package:todo_app_bloc_sqflite/models/todo.dart';

class AddTodoBloc extends Bloc<AddTodoEvent, AddTodoState> {
  final List<Todo> todos = [];
  AddTodoBloc() : super(AddTodoInitialState()) {
    on<AddTodoEvent>((event, emit) {
      if (event is AddTodoInitialEvent) {
        emit(AddTodoInitialState());
      }

      if (event is AddTodoButtonPressed) {
        try {
          Todo todo = event.todo;
          print(todos);
          todos.add(todo);
          print(todos);
          emit(AddTodoSuccessState());
        } catch (e) {
          emit(AddTodoErrorState(message: "Une erreur est survenue"));
        }
      }
    });
  }
}
