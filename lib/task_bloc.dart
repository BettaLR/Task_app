import 'package:bloc/bloc.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(const TaskState([])) {
    on<AddTaskEvent>(_onAddTask);
    on<DeleteTaskEvent>(_onDeleteTask);
  }

  void _onAddTask(AddTaskEvent event, Emitter<TaskState> emit) {
    final updatedTasks = List<String>.from(state.tasks)..add(event.task);
    emit(TaskState(updatedTasks));
  }

  void _onDeleteTask(DeleteTaskEvent event, Emitter<TaskState> emit) {
    final updatedTasks = List<String>.from(state.tasks)..remove(event.task);
    emit(TaskState(updatedTasks));
  }
}
