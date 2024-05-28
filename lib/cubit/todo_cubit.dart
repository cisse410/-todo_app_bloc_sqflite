import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/todo.dart';

class TodoCubit extends Cubit<List<Todos>> {
  TodoCubit() : super([]);

  void addTodo(String title) {
    if (title.isEmpty) {
      print('Title not be empty!');
      return;
    }
    final todo = Todos(name: title, createdAt: DateTime.now());
    // state.add(todo);
    // emit([...state]);
    emit([...state, todo]);
  }

  @override
  void onChange(Change<List<Todos>> change) {
    print(change);
    super.onChange(change);
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    super.onError(error, stackTrace);
    print(error);
    const SnackBar(content: Text('Error'));
  }
}
