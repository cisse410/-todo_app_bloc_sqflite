// Cette classe abstraite est utilisee pour indiquer les differents
// etats possibles
import 'package:equatable/equatable.dart';

abstract class AddTodoState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Cet état représente l’état initial lorsque l’utilisateur
// n’a pas encore commencé à ajouter une tâche

final class AddTodoInitialState extends AddTodoState {}

// Cet état est utilisé pour indiquer que l’application
// est en train de traiter la demande d’ajout d’une tâche

final class LoadingAddTodoState extends AddTodoState {}

// Cet état indique que l’ajout de la tâche a été effectué avec succès

final class AddTodoSuccessState extends AddTodoState {}

// Cet état est utilisé pour indiquer qu’il
// y a eu une erreur lors de l’ajout de la tâche
class AddTodoErrorState extends AddTodoState {
  final String message;
  AddTodoErrorState({required this.message});

  @override
  List<Object?> get props => [];
}
