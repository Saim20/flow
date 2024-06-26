
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/models/comment.dart';
import 'package:third_eye/src/models/member.dart';

enum Priority { low, medium, high }

class Task {
  String name;
  String description;
  String projectId;
  bool completed;
  List<Member> assignees;
  List<Comment> comments;
  Priority priority;
  DateTime deadline;
  String? id;

  Task({
    required this.name,
    required this.assignees,
    required this.projectId,
    required this.description,
    this.priority = Priority.low,
    this.completed = false,
    this.id,
    this.comments = const [],
    required this.deadline,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'projectId': projectId,
      'completed': completed,
      'assignees': assignees.map((e) => e.id).toList(),
      'comments': comments.map((e) => e.toMap()).toList(),
      'deadline': deadline,
      'priority': priority.index,
      'description': description,
    };
  }

  factory Task.fromMap(
      Map<String, dynamic> map, DataController dataController) {
    return Task(
      name: map['name'],
      projectId: map['projectId'],
      completed: map['completed'],
      assignees: map['assignees']
          .map<Member>((e) => dataController.getMember(e))
          .toList(),
      comments: map['comments']
          .map<Comment>((e) => Comment.fromMap(e, dataController))
          .toList(),
      deadline: map['deadline'].toDate(),
      description: map['description'],
      priority: Priority.values[map['priority']],
      id: map['id'],
    );
  }
}
