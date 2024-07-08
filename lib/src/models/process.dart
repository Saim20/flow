import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/colors.dart';
import 'package:third_eye/src/models/project.dart';

class Process {
  String? id;
  String name;
  List<Stage> stages;

  Process({
    required this.id,
    required this.name,
    required this.stages,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'stages': stages.map((e) => e.toMap()).toList(),
    };
  }

  factory Process.fromMap(Map<String, dynamic> map,String id) {
    List<Stage> stages = [];
    for (var element in map['stages']) {
      stages.add(Stage.fromMap(element));
    }
    return Process(
      name: map['name'],
      stages: stages,
      id: id,
    );
  }
}

class Stage {
  String name;
  Color color;
  List<Project> projects;

  Stage({
    required this.name,
    this.color = Colors.blue,
    this.projects = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'color': toHex(color),
    };
  }

  factory Stage.fromMap(Map<String, dynamic> map) {
    final name = map['name'];
    final color = fromHex(map['color']);
    return Stage(
      name: name,
      color: color,
    );
  }
}
