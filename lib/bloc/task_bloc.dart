import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class TaskEvent {}

class AddTask extends TaskEvent {
  final String task;

  AddTask(this.task);
}

class RemoveTask extends TaskEvent {
  final int index;

  RemoveTask(this.index);
}

// States
abstract class TaskState {}

class TaskInitial extends TaskState {}

class TaskLoaded extends TaskState {
  final List<String> tasks;

  TaskLoaded(this.tasks);
}

// BLoC
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final List<String> _tasks = [];

  TaskBloc() : super(TaskInitial()) {
    // Registrar los manejadores de eventos
    on<AddTask>((event, emit) {
      _tasks.add(event.task);
      emit(TaskLoaded(List.from(_tasks)));
    });

    on<RemoveTask>((event, emit) {
      if (event.index >= 0 && event.index < _tasks.length) {
        _tasks.removeAt(event.index);
        emit(TaskLoaded(List.from(_tasks)));
      }
    });
  }
}
