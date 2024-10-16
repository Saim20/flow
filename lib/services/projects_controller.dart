import 'dart:developer';

import 'package:flow/models/project.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flutter/material.dart';

final projectsController = ProjectsController();

class ProjectsController with ChangeNotifier {
  Map<String, Project> projects = {};

  Future<String> retrieveCompanyProjects() async {
    try {
      final projectsStream =
          dataController.companyDoc!.collection('projects').snapshots();
      projectsStream.listen((event) async {
        projects.clear();
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            projects[doc.id] =
                Project.fromMap(doc.data(), dataController, doc.id);
          }
          notifyListeners();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve projects';
    }
  }

  Future<String> deleteProject(Project project) async {
    try {
      await dataController.companyDoc!
          .collection('projects')
          .doc(project.id)
          .delete();
      projects.remove(project.id);
      // ? Remove all tasks that belong to this project
      for (var task in tasksController.projectTasks.values) {
        if (task.projectId == project.id) {
          tasksController.deleteTask(task);
        }
      }
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete project';
    }
  }

  Future<String> uploadProject(Project project) async {
    try {
      log('uploading project ${project.name}');
      final doc = await dataController.companyDoc!
          .collection('projects')
          .add(project.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return "failed";
    }
  }

  Future<String> updateProject(Project project) async {
    try {
      await dataController.companyDoc!
          .collection('projects')
          .doc(project.id)
          .update(project.toMap());
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update project';
    }
  }
}
