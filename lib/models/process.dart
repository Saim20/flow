import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/helpers/colors.dart';
import 'package:third_eye/models/client.dart';

class Process {
  String? id;
  String name;
  String uid;
  List<String> departments;
  List<Stage> stages;

  Process({
    this.id,
    required this.name,
    required this.stages,
    required this.uid,
    required this.departments,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'stages': stages.map((e) => e.toMap()).toList(),
      'uid': uid,
      'departments': departments,
    };
  }

  factory Process.fromMap(Map<String, dynamic> map, String id) {
    List<Stage> stages = [];
    try {
      for (var element in map['stages']) {
        stages.add(Stage.fromMap(element, id));
      }
    } catch (e) {
      log(e.toString());
    }
    return Process(
      name: map['name'],
      stages: stages,
      id: id,
      uid: map['uid'] ?? '',
      departments: List<String>.from(map['departments']),
    );
  }

  List<Client> getClients(DataController dataController) {
    List<Client> clients = [];
    for (var stage in stages) {
      clients.addAll(dataController.clients.values
          .where((element) => element.currentStage == stage.name));
    }
    return clients;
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

  List<Client> getClients(DataController dataController) {
    return dataController.clients.values
        .where((element) =>
            element.currentStage == name && element.processId == processId)
        .toList();
  }
}
