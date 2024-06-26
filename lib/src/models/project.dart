import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/models/member.dart';
import 'package:third_eye/src/models/task.dart';

class Project /* Client */ {
  String id;
  String name;
  String? processtId;
  String? currentStage;
  String description;
  List<Task> tasks;
  Member lead;
  List<Member> employees;
  String? department;

  Project({
    required this.id,
    required this.name,
    required this.lead,
    required this.employees,
    required this.description,
    this.department,
    this.tasks = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lead': lead.id,
      'members': employees.map((e) => e.id).toList(),
      'department': department,
      'tasks': tasks.map((e) => e.toMap()).toList(),
      'processtId': processtId,
      'currentStage': currentStage,
    };
  }

  factory Project.fromMap(
      Map<String, dynamic> map, DataController dataController) {
    return Project(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      lead: dataController.getMember(map['lead'])!,
      employees: map['members']
          .map<Member>((e) => dataController.getMember(e))
          .toList(),
      department: map['department'],
      tasks: map['tasks']
          .map<Task>((e) => Task.fromMap(e, dataController))
          .toList(),
    );
  }
}
