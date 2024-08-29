import 'dart:developer';

import 'package:flow/models/task.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/models/client.dart';

class Process {
  String? id;
  String name;
  String uid;
  String description;
  List<String> departments;
  List<Stage> stages;

  Process({
    this.id,
    required this.name,
    required this.stages,
    required this.uid,
    required this.departments,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'stages': stages.map((e) => e.toMap()).toList(),
      'uid': uid,
      'departments': departments,
      'description': description,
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
      description: map['description'],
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
  String description;
  String processId;

  Stage({
    required this.name,
    required this.processId,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
    };
  }

  factory Stage.fromMap(Map<String, dynamic> map, String processId) {
    final name = map['name'];
    return Stage(
      name: name,
      processId: processId,
      description: map['description'],
    );
  }

  List<Client> getClients(DataController dataController) {
    List<Client> clients = dataController.clients.values
        .where((element) => element.currentStage == name)
        .toList();
    return clients;
  }

  List<Task> getTasks(DataController dataController) {
    List<Task> tasks = dataController.processTasks.values
        .where((element) =>
            element.currentStage == name && element.processId == processId)
        .toList();
    return tasks;
  }
}
