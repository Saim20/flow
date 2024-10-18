import 'dart:developer';

import 'package:flow/models/milestone.dart';
import 'package:flow/models/project.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flutter/material.dart';

final projectsController = ProjectsController();

class ProjectsController with ChangeNotifier {
  Map<String, Project> projects = {};
  Map<String, Milestone> milestones = {};

  Future<String> retrieveCompanyProjects() async {
    try {
      final projectsStream =
          dataController.companyDoc!.collection('projects').snapshots();
      projectsStream.listen((event) async {
        projects.clear();
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            projects[doc.id] = Project.fromMap(doc.data(), doc.id);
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
      final data = project.toMap();
      data['updated'] = DateTime.now();
      data.remove('id');
      final doc =
          await dataController.companyDoc!.collection('projects').add(data);
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return "failed";
    }
  }

  Future<String> updateProject(Project project) async {
    try {
      final data = project.toMap();
      data['updated'] = DateTime.now();
      data.remove('id');
      await dataController.companyDoc!
          .collection('projects')
          .doc(project.id)
          .update(data);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update project';
    }
  }

  // ? Milestones
  // ? Milestones
  // ? Milestones

  Future<String> retrieveCompanyMilestones() async {
    try {
      final milestonesStream =
          dataController.companyDoc!.collection('milestones').snapshots();
      milestonesStream.listen((event) async {
        milestones.clear();
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            milestones[doc.id] = Milestone.fromMap(doc.data(), doc.id);
          }
          notifyListeners();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve milestones';
    }
  }

  Future<String> deleteMilestone(Milestone milestone) async {
    try {
      await dataController.companyDoc!
          .collection('milestones')
          .doc(milestone.id)
          .delete();
      milestones.remove(milestone.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete milestone';
    }
  }

  Future<String> uploadMilestone(Milestone milestone) async {
    try {
      final data = milestone.toMap();
      data['updated'] = DateTime.now();
      data.remove('id');
      final doc =
          await dataController.companyDoc!.collection('milestones').add(data);
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return "failed";
    }
  }

  Future<String> updateMilestone(Milestone milestone) async {
    try {
      final data = milestone.toMap();
      data['updated'] = DateTime.now();
      data.remove('id');
      await dataController.companyDoc!
          .collection('milestones')
          .doc(milestone.id)
          .update(data);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update milestone';
    }
  }
}
