import 'dart:developer';

import 'package:flow/models/comment.dart';
import 'package:flow/models/task.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final tasksController = TasksController();

class TasksController with ChangeNotifier {
  Map<String, Task> projectTasks = {};
  Map<String, Task> processTasks = {};
  Map<String, Task> departmentTasks = {};

  Future<String> retrieveCompanyTasks() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      // prefs.clear();
      final DateTime? lastChecked = prefs.getString('lastChecked') == null
          ? null
          : DateTime.parse(prefs.getString('lastChecked')!);

      if (lastChecked == null) {
        final tasksStream =
            dataController.companyDoc!.collection('tasks').snapshots();
        tasksStream.listen((event) async {
          if (event.docs.isNotEmpty) {
            departmentTasks.clear();
            projectTasks.clear();
            processTasks.clear();
            List<String> taskStrings = [];
            for (var doc in event.docs) {
              Task task = Task.fromMap(doc.data(), doc.id);
              taskStrings.add(task.toJson());
              if (task.department != null) {
                departmentTasks[doc.id] = task;
              }
              if (task.projectId != null) {
                projectTasks[doc.id] = task;
              }
              if (task.processId != null) {
                processTasks[doc.id] = task;
              }
            }
            prefs.setStringList('tasks', taskStrings);
            notifyListeners();
          }
        });
        prefs.setString('lastChecked', DateTime.now().toString());
      } else {
        List<String> taskStrings = prefs.getStringList('tasks')!;
        for (var element in taskStrings) {
          Task task = Task.fromJson(element);
          if (task.department != null) {
            departmentTasks[task.id!] = task;
          }
          if (task.projectId != null) {
            projectTasks[task.id!] = task;
          }
          if (task.processId != null) {
            processTasks[task.id!] = task;
          }
        }
        final tasksStream = dataController.companyDoc!
            .collection('tasks')
            .where('updated', isGreaterThan: lastChecked)
            .snapshots();
        tasksStream.listen((event) async {
          if (event.docs.isNotEmpty) {
            List<String> taskStrings = [];
            for (var doc in event.docs) {
              Task task = Task.fromMap(doc.data(), doc.id);
              taskStrings.add(task.toJson());
              if (task.department != null) {
                departmentTasks[doc.id] = task;
              }
              if (task.projectId != null) {
                projectTasks[doc.id] = task;
              }
              if (task.processId != null) {
                processTasks[doc.id] = task;
              }
            }
            prefs.setStringList('tasks', taskStrings);
            notifyListeners();
          }
        });
        prefs.setString('lastChecked', DateTime.now().toString());
      }
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve tasks';
    }
  }

  List<Task> getAllTasksOfUser() {
    List<Task> tasks = [];
    for (var task in departmentTasks.values) {
      for (var member in task.assignees) {
        if (member.id == authController.user!.uid) {
          tasks.add(task);
        }
      }
    }
    for (var task in projectTasks.values) {
      for (var member in task.assignees) {
        if (member.id == authController.user!.uid) {
          tasks.add(task);
        }
      }
    }
    for (var task in processTasks.values) {
      for (var member in task.assignees) {
        if (member.id == authController.user!.uid) {
          tasks.add(task);
        }
      }
    }
    return tasks;
  }

  List<Task> getAllNotStartedTasks() {
    List<Task> allTasks = getAllTasksOfUser();
    List<Task> notStartedTasks = [];
    for (var task in allTasks) {
      if (task.status == "Not Started") {
        notStartedTasks.add(task);
      }
    }
    return notStartedTasks;
  }

  List<Task> getAllOngoingTasks() {
    List<Task> allTasks = getAllTasksOfUser();
    List<Task> ongoingTasks = [];
    for (var task in allTasks) {
      if (task.status == "Ongoing") {
        ongoingTasks.add(task);
      }
    }
    return ongoingTasks;
  }

  List<Task> getAllCompletedTasks() {
    List<Task> allTasks = getAllTasksOfUser();
    List<Task> completedTasks = [];
    for (var task in allTasks) {
      if (task.status == "Completed") {
        completedTasks.add(task);
      }
    }
    return completedTasks;
  }

  List<Task> getAllTasksWithIssues() {
    List<Task> allTasks = getAllTasksOfUser();
    List<Task> tasksWithIssues = [];
    for (var task in allTasks) {
      if (task.status == "Issue Raised") {
        tasksWithIssues.add(task);
      }
    }
    return tasksWithIssues;
  }

  Future<String> deleteTask(Task task) async {
    try {
      await dataController.companyDoc!
          .collection('tasks')
          .doc(task.id)
          .delete();
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete task';
    }
  }

  Future<String> updateTask(Task task) async {
    try {
      final data = task.toMap();
      data.remove('id');
      data['updated'] = DateTime.now();
      await dataController.companyDoc!
          .collection('tasks')
          .doc(task.id)
          .update(data);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update task';
    }
  }

  Future<String> uploadTask(Task task) async {
    try {
      final data = task.toMap();
      data['updated'] = DateTime.now();
      data.remove('id');
      final doc =
          await dataController.companyDoc!.collection('tasks').add(data);
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<List<Comment>> getTaskComments(Task task) async {
    try {
      List<Comment> comments = [];
      final commentsCollection = await dataController.companyDoc!
          .collection('comments')
          .where('taskId', isEqualTo: task.id)
          .get();
      if (commentsCollection.docs.isNotEmpty) {
        for (var doc in commentsCollection.docs) {
          final comment = Comment.fromMap(doc.data());
          comments.add(comment);
        }
      }
      return comments;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}
