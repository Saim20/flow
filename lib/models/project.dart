import 'package:flow/services/data/data_controller.dart';
import 'package:flow/models/member.dart';
import 'package:flow/models/task.dart';
import 'package:flow/services/tasks_controller.dart';

class Project {
  String? id;
  List<String> departments;
  String description;
  String name;
  String uid;
  DateTime startDate;
  List<String> milestones;
  Member? lead; // can be empty
  List<Member> employees;

  Project({
    required this.name,
    required this.employees,
    required this.description,
    required this.milestones,
    required this.uid,
    required this.startDate,
    required this.departments,
    this.id,
    this.lead,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lead': lead?.id,
      'members': employees.map((e) => e.id).toList(),
      'departments': departments,
      'startDate': startDate,
      'milestones': milestones,
      'uid': uid,
      'id': id,
    };
  }

  factory Project.fromMap(
      Map<String, dynamic> map, DataController dataController, String id) {
    List<String> milestones =
        map['milestones'] == null ? [] : List<String>.from(map['milestones']);
    return Project(
      id: id,
      name: map['name'],
      description: map['description'],
      lead: map['lead'] == null ? null : dataController.getMember(map['lead']),
      employees: dataController.getMembers(map['members']),
      milestones: milestones,
      uid: map['uid'] ?? '',
      startDate:
          map['startDate'] == null ? DateTime.now() : map['startDate'].toDate(),
      departments: map['departments'] == null
          ? []
          : List<String>.from(map['departments']),
    );
  }

  List<Task> getTasks() {
    return tasksController.projectTasks.values
        .where((task) => task.projectId == id)
        .toList();
  }
}
