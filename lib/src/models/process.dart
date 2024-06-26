import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/colors.dart';
import 'package:third_eye/src/models/project.dart';

class Process {
  String name;
  List<Stage> stages;

  Process({
    required this.name,
    required this.stages,
  });

  Map<String, dynamic> toMap() {
    List<String> stagesStrings = [];
    for (var stage in stages) {
      stagesStrings.add('${stage.name}-${toHex(stage.color)}');
    }
    return {
      'name': name,
      'stages': stagesStrings,
    };
  }

  factory Process.fromMap(Map<String, dynamic> map) {
    List<Stage> stages = [];
    for (var stage in map['stages']) {
      List<String> stageParts = stage.split('-');
      stages.add(
        Stage(
          name: stageParts[0],
          color: fromHex(stageParts[1]),
        ),
      );
    }
    return Process(
      name: map['name'],
      stages: stages,
    );
  }
}

class Stage {
  String name;
  Color color;
  Project? project;

  Stage({
    required this.name,
    this.color = Colors.blue,
    this.project,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'color': toHex(color),
    };
  }
}
