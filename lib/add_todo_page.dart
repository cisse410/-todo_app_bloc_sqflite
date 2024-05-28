import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_bloc_sqflite/cubit/todo_cubit.dart';

class AddTodoPage extends StatelessWidget {
  const AddTodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController addTodoController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Todo',
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 30.0,
          ),
          child: Column(
            children: [
              TextField(
                controller: addTodoController,
                decoration: const InputDecoration(
                  hintText: 'Title',
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: GestureDetector(
                  onTap: () {
                    BlocProvider.of<TodoCubit>(context)
                        .addTodo(addTodoController.text.trim());
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: 170,
                    height: 30,
                    decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Align(
                      child: Text(
                        'Add',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
