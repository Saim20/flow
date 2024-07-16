import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/task.dart';

class Project /* Client */ {
  String? id;
  String? processId; // process Dropdown
  String? currentStage; // process Dropdown
  String? department; // optional
  String description;
  String name;
  String uid;
  List<Task> tasks;
  // TODO implement Sorting
  List<String> milestones;
  Member? lead; // can be empty
  List<Member> employees;

  Project({
    required this.name,
    required this.employees,
    required this.description,
    required this.milestones,
    required this.tasks,
    required this.uid,
    this.id,
    this.lead,
    this.department,
    this.processId,
    this.currentStage,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lead': lead?.id,
      'members': employees.map((e) => e.id).toList(),
      'department': department,
      'processId': processId,
      'currentStage': currentStage,
      'milestones': milestones,
      'uid': uid,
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
      employees: map['members']
          .map<Member>((e) => dataController.getMember(e)!)
          .toList(),
      department: map['department'],
      processId: map['processId'],
      currentStage: map['currentStage'],
      milestones: milestones,
      uid: map['uid'] ?? '',
      tasks: [],
    );
  }
}
