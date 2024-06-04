import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_bloc_sqflite/add_todo_bloc_page.dart';
import 'package:todo_app_bloc_sqflite/bloc/todo_bloc_bloc.dart';
import 'package:todo_app_bloc_sqflite/todo_list_bloc.dart';

import 'add_todo_page.dart';
import 'cubit/todo_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TodoCubit()),
        BlocProvider(create: (context) => AddTodoBloc()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
            useMaterial3: true,
            inputDecorationTheme: const InputDecorationTheme(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 1.5,
                    )),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    borderSide: BorderSide(
                      color: Colors.grey,
                      width: 1.5,
                    )),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey)),
                hintStyle: TextStyle(color: Colors.grey, fontSize: 14)),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.teal,
            )),
        initialRoute: '/',
        routes: {
          // '/': (context) => const TodoList(),
          '/': (context) => const TodoBlocPage(),
          '/add-todo': (context) => const AddTodoPage(),
          '/add-todo-bloc': (context) => const AddTodoBlocPage(),
        },
      ),
    );
  }
}
