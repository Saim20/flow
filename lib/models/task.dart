import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flow/services/data/data_controller.dart';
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
  String status;
  List<Member> assignees;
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
    this.status = 'Not Started',
    this.milestone,
    this.projectId,
    this.id,
    this.department,
    this.processId,
    this.currentStage,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'assignees': assignees.map((e) => e.id).toList(),
      'deadline': deadline,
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
      'status': status,
    };
  }

  factory Task.fromMap(
      Map<String, dynamic> map, DataController dataController, String id) {
    return Task(
      name: map['name'],
      assignees: map['assignees']
          .map<Member>((e) => dataController.getMember(e)!)
          .toList(),
      deadline: map['deadline'].toDate(),
      description: map['description'],
      start: map['start'].toDate(),
      uid: map['uid'] ?? '',
      id: id,
      reposted: map['reposted'] ?? 0,
      department: map['department'],
      projectId: map['projectId'],
      milestone: map['milestone'],
      processId: map['processId'],
      currentStage: map['currentStage'],
      status: map['status'],
    );
  }

  String toJson() {
    final map = toMap();
    map['deadline'] = deadline.toString();
    map['start'] = start.toString();
    return jsonEncode(map);
  }

  factory Task.fromJson(String source) {
    final map = jsonDecode(source);
    map['deadline'] = Timestamp.fromDate(DateTime.parse(map['deadline']));
    map['start'] = Timestamp.fromDate(DateTime.parse(map['start']));
    return Task.fromMap(map, dataController, map['id']);
  }
}
