import 'package:flow/models/milestone.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/models/task.dart';
import 'package:flow/services/projects_controller.dart';
import 'package:flow/services/tasks_controller.dart';

class Project {
  String? id;
  List<String> departments;
  String description;
  String name;
  String uid;
  Employee? lead; // can be empty

  Project({
    required this.name,
    required this.description,
    required this.uid,
    required this.departments,
    this.id,
    this.lead,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'lead': lead?.id,
      'departments': departments,
      'uid': uid,
      'id': id,
    };
  }

  factory Project.fromMap(Map<String, dynamic> map, String id) {
    return Project(
      id: id,
      name: map['name'],
      description: map['description'],
      lead:
          map['lead'] == null ? null : dataController.getEmployee(map['lead']),
      uid: map['uid'] ?? '',
      departments: map['departments'] == null
          ? []
          : List<String>.from(map['departments']),
    );
  }

  List<Task> get tasks {
    return tasksController.projectTasks.values
        .where((task) => task.projectId == id)
        .toList();
  }

  List<Milestone> get milestones {
    return projectsController.milestones.values
        .where((milestone) => milestone.projectId == id)
        .toList();
  }

  DateTime get startDate {
    return milestones
        .map((e) => e.startDate)
        .reduce((value, element) => value.isBefore(element) ? value : element);
  }

  DateTime get endDate {
    return milestones
        .map((e) => e.endDate)
        .reduce((value, element) => value.isAfter(element) ? value : element);
  }
}
