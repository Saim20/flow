import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/models/member.dart';

enum Priority { low, medium, high }

class Task {
  String name;
  String description;
  String? projectId; // project Dropdown
  String? milestone; // project Text
  String? department; // optional
  bool completed;
  List<Member> assignees;
  Priority priority;
  DateTime deadline;
  String uid;
  DateTime start; // if null > DateTime.now()
  String? id;
  int reposted;

  Task({
    required this.name,
    required this.assignees,
    required this.description,
    required this.deadline,
    required this.start,
    required this.uid,
    required this.reposted,
    this.milestone,
    this.projectId,
    this.priority = Priority.low,
    this.completed = false,
    this.id,
    this.department,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'completed': completed,
      'assignees': assignees.map((e) => e.id).toList(),
      'deadline': deadline,
      'priority': priority.index,
      'description': description,
      'projectId': projectId,
      'start': start,
      'id': id,
      'milestone': milestone,
      'department': department,
      'uid': uid,
      'reposted': reposted,
    };
  }

  factory Task.fromMap(
      Map<String, dynamic> map, DataController dataController, String id) {
    return Task(
      name: map['name'],
      completed: map['completed'],
      assignees: map['assignees']
          .map<Member>((e) => dataController.getMember(e)!)
          .toList(),
      deadline: map['deadline'].toDate(),
      description: map['description'],
      priority: Priority.values[map['priority']],
      projectId: map['projectId'],
      start: map['start'] == null ? DateTime.now() : map['start'].toDate(),
      milestone: map['milestone'],
      department: map['department'],
      uid: map['uid'] ?? '',
      id: id,
      reposted: map['reposted'] ?? 0,
    );
  }
}
