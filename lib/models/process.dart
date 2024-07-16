import 'package:flutter/material.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/colors.dart';
import 'package:third_eye/models/project.dart';

class Process {
  String? id;
  String name;
  String uid;
  List<Stage> stages;

  Process({
    this.id,
    required this.name,
    required this.stages,
    required this.uid,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'stages': stages.map((e) => e.toMap()).toList(),
    };
  }

  factory Process.fromMap(Map<String, dynamic> map, String id) {
    List<Stage> stages = [];
    for (var element in map['stages']) {
      stages.add(Stage.fromMap(element, id));
    }
    return Process(
      name: map['name'],
      stages: stages,
      id: id,
      uid: map['uid'] ?? '',
    );
  }

  List<Project> getProjects(DataController dataController) {
    List<Project> projects = [];
    for (var stage in stages) {
      projects.addAll(dataController.projects.values
          .where((element) => element.currentStage == stage.name));
    }
    return projects;
  }
}

class Stage {
  String name;
  Color color;
  String processId;

  Stage({
    required this.name,
    required this.processId,
    this.color = Colors.blue,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'color': colorName(color),
    };
  }

  factory Stage.fromMap(Map<String, dynamic> map, String processId) {
    final name = map['name'];
    final color = fromName(map['color']);
    return Stage(
      name: name,
      color: color,
      processId: processId,
    );
  }

  List<Project> getProjects(DataController dataController) {
    return dataController.projects.values
        .where((element) =>
            element.currentStage == name && element.processId == processId)
        .toList();
  }
}
