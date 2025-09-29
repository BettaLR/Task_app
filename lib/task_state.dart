import 'package:equatable/equatable.dart';

class TaskState extends Equatable {
  final List<String> tasks;

  const TaskState(this.tasks);

  @override
  List<Object> get props => [tasks];
}
