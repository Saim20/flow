import 'package:flow/services/data/data_controller.dart';
import 'package:flow/models/member.dart';
import 'package:flow/models/task.dart';
import 'package:flow/services/tasks_controller.dart';

class Lead {
  String? id;
  String processId;
  String? industry;
  String? currentStage;
  String description;
  String name;
  String uid;
  Member? lead; // can be empty
  Map<String, String> files;
  List<Member> employees;

  Lead(
      {required this.name,
      required this.employees,
      required this.description,
      required this.uid,
      required this.currentStage,
      required this.processId,
      required this.files,
      this.id,
      this.lead,
      this.industry});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lead': lead?.id,
      'members': employees.map((e) => e.id).toList(),
      'processId': processId,
      'currentStage': currentStage,
      'uid': uid,
      'industry': industry,
      'files': files,
      'id': id,
    };
  }

  factory Lead.fromMap(
      Map<String, dynamic> map, DataController dataController, String id) {
    Map<String, dynamic> files = {};
    if (map['files'] != null) {
      files = map['files'];
    }
    Map<String, String> filesString = {};
    files.forEach((key, value) {
      filesString[key] = value.toString();
    });
    return Lead(
      id: id,
      name: map['name'],
      description: map['description'],
      lead: map['lead'] == null ? null : dataController.getMember(map['lead']),
      employees: map['members']
          .map<Member>((e) => dataController.getMember(e)!)
          .toList(),
      processId: map['processId'],
      currentStage: map['currentStage'],
      uid: map['uid'] ?? '',
      industry: map['industry'],
      files: filesString,
    );
  }

  List<Task> getTasks() {
    return tasksController.projectTasks.values
        .where((task) => task.projectId == id)
        .toList();
  }
}
