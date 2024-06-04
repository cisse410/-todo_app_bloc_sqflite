import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_bloc_sqflite/bloc/todo_bloc_bloc.dart';
import 'package:todo_app_bloc_sqflite/bloc/todo_bloc_event.dart';
import 'package:todo_app_bloc_sqflite/bloc/todo_bloc_state.dart';
import 'package:todo_app_bloc_sqflite/models/todo.dart';

class AddTodoBlocPage extends StatefulWidget {
  const AddTodoBlocPage({super.key});

  @override
  State<AddTodoBlocPage> createState() => _AddTodoBlocPageState();
}

class _AddTodoBlocPageState extends State<AddTodoBlocPage> {
  late TextEditingController addTodoController;
  late GlobalKey<FormState> formKey;
  @override
  void initState() {
    BlocProvider.of<AddTodoBloc>(context).add(AddTodoInitialEvent());
    addTodoController = TextEditingController();
    formKey = GlobalKey();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Todo with BLoC',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: <Widget>[
              BlocBuilder<AddTodoBloc, AddTodoState>(
                builder: ((context, state) {
                  if (state is AddTodoErrorState) {
                    return messageText(message: state.message, type: 'Error');
                  } else if (state is AddTodoSuccessState) {
                    return messageText(
                        message: 'Tâche ajouté', type: 'success');
                  }
                  return Container();
                }),
              ),
              const SizedBox(
                height: 12,
              ),
              formField(controller: addTodoController, hintText: 'Title'),
              const SizedBox(
                height: 12,
              ),
              // TextField(
              //   controller: addTodoController,
              //   decoration: const InputDecoration(
              //     hintText: 'Title',
              //   ),
              // ),
              const SizedBox(
                height: 12,
              ),
              ElevatedButton(
                  onPressed: () {
                    if (isFormValid()) {
                      Todo todo = Todo(
                        name: addTodoController.text.trim(),
                        createdAt: DateTime.now(),
                        // content: addTodoController.content.value.text
                      );
                      BlocProvider.of<AddTodoBloc>(context)
                          .add(AddTodoButtonPressed(todo: todo));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      fixedSize: Size(MediaQuery.of(context).size.width, 30)),
                  child: const Text(
                    'Ajouter',
                    style: TextStyle(color: Colors.white),
                  )),
              // Padding(
              //   padding: const EdgeInsets.symmetric(vertical: 12.0),
              //   child: GestureDetector(
              //     onTap: () {
              //       BlocProvider.of<AddTodoBloc>(context).add(
              //           AddTodoButtonPressed(
              //               todo: Todo(
              //                   name: addTodoController.text.trim(),
              //                   createdAt: DateTime.now())));
              //     },
              //     child: Container(
              //       width: 130,
              //       height: 40,
              //       decoration: BoxDecoration(
              //           color: Colors.teal,
              //           borderRadius: BorderRadius.circular(12)),
              //       child: const Align(
              //         child: Text(
              //           'Add',
              //           style: TextStyle(
              //             color: Colors.white,
              //             fontWeight: FontWeight.w700,
              //             fontSize: 25,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  TextFormField formField({
    required TextEditingController controller,
    required String hintText,
    bool isRequired = true,
  }) =>
      TextFormField(
        controller: controller,
        keyboardType: TextInputType.text,
        cursorColor: Colors.black,
        validator: (value) {
          if (isRequired) {
            if (value == null || value.isEmpty) {
              return 'Ce champ est obligatoire.';
            }
          }
          return null;
        },
        decoration: InputDecoration(hintText: hintText),
      );

  bool isFormValid() => addTodoController.text.isNotEmpty;

  Center messageText({
    required String message,
    required String type,
  }) =>
      Center(
        child: Text(
          message,
          style: TextStyle(
            color:
                type == 'success' ? Colors.green.shade700 : Colors.red.shade700,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.normal,
          ),
        ),
      );
}
