import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/task.dart';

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
      milestones: milestones,
      uid: map['uid'] ?? '',
      startDate:
          map['startDate'] == null ? DateTime.now() : map['startDate'].toDate(),
      departments:
          map['department'] == null ? [] : List<String>.from(map['department']),
    );
  }

  List<Task> getTasks(DataController dataController) {
    return dataController.tasks.values
        .where((task) => task.projectId == id)
        .toList();
  }
}
