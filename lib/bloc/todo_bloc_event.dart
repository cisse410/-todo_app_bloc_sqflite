import 'package:equatable/equatable.dart';
import 'package:todo_app_bloc_sqflite/models/todo.dart';

abstract class AddTodoEvent extends Equatable {
  const AddTodoEvent();

  @override
  List<Object> get props => [];
}

class AddTodoInitialEvent extends AddTodoEvent {}

class AddTodoButtonPressed extends AddTodoEvent {
  final Todo todo;
  const AddTodoButtonPressed({required this.todo});

  @override
  List<Object> get props => [todo];
}
