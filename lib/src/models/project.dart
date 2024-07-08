import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/models/member.dart';
import 'package:third_eye/src/models/task.dart';

class Project /* Client */ {
  String? id;
  String? processId;
  String? currentStage;
  String? department;
  String description;
  String name;
  List<Task> tasks;
  Member lead;
  List<Member> employees;

  Project({
    required this.id,
    required this.name,
    required this.lead,
    required this.employees,
    required this.description,
    this.department,
    this.processId,
    this.currentStage,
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
      'processId': processId,
      'currentStage': currentStage,
    };
  }

  factory Project.fromMap(
      Map<String, dynamic> map, DataController dataController,String id) {
    return Project(
      id: id,
      name: map['name'],
      description: map['description'],
      lead: dataController.getMember(map['lead'])!,
      employees: map['members']
          .map<Member>((e) => dataController.getMember(e)!)
          .toList(),
      department: map['department'],
      tasks: map['tasks']
          .map<Task>((e) => Task.fromMap(e, dataController))
          .toList(),
      processId: map['processId'],
      currentStage: map['currentStage'],
    );
  }

  Project copyWith({
    String? id,
    String? name,
    String? processId,
    String? currentStage,
    String? description,
    List<Task>? tasks,
    Member? lead,
    List<Member>? employees,
    String? department,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      processId: processId ?? this.processId,
      currentStage: currentStage ?? this.currentStage,
      description: description ?? this.description,
      tasks: tasks ?? this.tasks,
      lead: lead ?? this.lead,
      employees: employees ?? this.employees,
      department: department ?? this.department,
    );
  }
}
