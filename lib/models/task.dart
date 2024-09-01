import 'package:flow/services/data_controller.dart';
import 'package:flow/models/member.dart';

enum Priority { low, medium, high }

class Task {
  String name;
  String description;
  String? projectId; // project Dropdown
  String? processId;
  String? currentStage;
  String? milestone; // project Text
  String? department; // optional
  bool completed;
  bool isssueRaised;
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
    this.processId,
    this.currentStage,
    this.isssueRaised = false,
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
      'processId': processId,
      'currentStage': currentStage,
      'isssueRaised': isssueRaised,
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
      start: map['start'] == null ? DateTime.now() : map['start'].toDate(),
      uid: map['uid'] ?? '',
      id: id,
      reposted: map['reposted'] ?? 0,
      department: map['department'],
      projectId: map['projectId'],
      milestone: map['milestone'],
      processId: map['processId'],
      currentStage: map['currentStage'],
      isssueRaised: map['isssueRaised'] ?? false,
    );
  }
}
