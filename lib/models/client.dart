import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/task.dart';

class Client {
  String? id;
  String processId;
  String? industry;
  String? currentStage;
  List<String> departments;
  String description;
  String name;
  String uid;
  DateTime startDate;
  List<String> milestones;
  Member? lead; // can be empty
  List<Member> employees;

  Client({
    required this.name,
    required this.employees,
    required this.description,
    required this.milestones,
    required this.uid,
    required this.startDate,
    required this.departments,
    required this.currentStage,
    required this.processId,
    this.id,
    this.lead,
    this.industry
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lead': lead?.id,
      'members': employees.map((e) => e.id).toList(),
      'department': departments,
      'processId': processId,
      'currentStage': currentStage,
      'milestones': milestones,
      'startDate': startDate,
      'uid': uid,
    };
  }

  factory Client.fromMap(
      Map<String, dynamic> map, DataController dataController, String id) {
    List<String> milestones =
        map['milestones'] == null ? [] : List<String>.from(map['milestones']);
    return Client(
      id: id,
      name: map['name'],
      description: map['description'],
      lead: map['lead'] == null ? null : dataController.getMember(map['lead']),
      employees: map['members']
          .map<Member>((e) => dataController.getMember(e)!)
          .toList(),
      processId: map['processId'],
      currentStage: map['currentStage'],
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
