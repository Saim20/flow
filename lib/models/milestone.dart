import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/models/task.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/tasks_controller.dart';

class Milestone {
  String? id;
  String projectId;
  String name;
  String description;
  String status;
  List<Employee> employees;
  DateTime startDate;
  DateTime endDate;

  Milestone({
    required this.name,
    required this.description,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.employees,
    required this.projectId,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'status': status,
      'startDate': startDate,
      'endDate': endDate,
      'employees': employees.map((e) => e.id).toList(),
      'projectId': projectId,
      'id': id,
    };
  }

  factory Milestone.fromMap(Map<String, dynamic> map, String id) {
    return Milestone(
      id: id,
      name: map['name'],
      description: map['description'],
      status: map['status'],
      startDate: map['startDate'].toDate(),
      endDate: map['endDate'].toDate(),
      employees: dataController.getEmployees(map['employees']),
      projectId: map['projectId'],
    );
  }

  // to json
  String toJson() {
    final data = toMap();
    data['startDate'] = startDate.toIso8601String();
    data['endDate'] = endDate.toIso8601String();
    data['employees'] = employees.map((e) => e.id).toList();
    return jsonEncode(data);
  }

  // from json
  factory Milestone.fromJson(String source) {
    final data = jsonDecode(source);
    data['startDate'] = Timestamp.fromDate(DateTime.parse(data['startDate']));
    data['endDate'] = Timestamp.fromDate(DateTime.parse(data['endDate']));
    return Milestone.fromMap(data, data['id']);
  }

  List<Task> get tasks {
    return tasksController.projectTasks.values
        .where((task) => task.milestoneId == id)
        .toList();
  }
}
