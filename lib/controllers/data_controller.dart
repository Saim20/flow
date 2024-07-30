import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:third_eye/controllers/auth_controller.dart';
import 'package:third_eye/models/client.dart';
import 'package:third_eye/models/comment.dart';
import 'package:third_eye/models/daily_account.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/name_link.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/models/up_user.dart';

final dataController = DataController();

class DataController with ChangeNotifier {
  final FirebaseFirestore _store = FirebaseFirestore.instance;

  List<AccountRecord> accounts = [];

  AuthController? _authController;

  Map<String, Member> members = {};
  Map<String, Task> tasks = {};
  bool initialTasksLoaded = false;
  Map<String, Project> projects = {};
  bool initialProjectsLoaded = false;
  Map<String, Client> clients = {};
  bool initialClientsLoaded = false;
  Map<String, Process> processes = {};
  bool initialProcessesLoaded = false;

  List<String> departments = [];

  List<NameLink>? sheets;
  List<NameLink>? dataTables;

  setAuthController(AuthController authController) {
    _authController = authController;
  }

  companyPostLogin() {
    final companyDataPath =
        _store.collection(_authController!.user!.company!).doc('data');
    getSheets(companyDataPath);
    getTables(companyDataPath);
    initializeSchedulerData();
  }

  void userPostLogin() {}

  Future<String> createUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String uid,
    String? profilePictureUrl,
  }) async {
    // * Create user if not exists
    try {
      final data = {
        'email': email,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      };
      await _store.collection('users').doc(uid).get().then((value) {
        if (!value.exists) {
          _store.collection('users').doc(uid).set(data);
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to create user';
    }
  }

  listenToUser(
      {required String id, required Function(UpUser user) listener}) async {
    try {
      _store.collection('users').doc(id).snapshots().listen((event) {
        if (event.exists) {
          Map<String, dynamic> user = event.data()!;
          listener(UpUser.fromMap(user, id));
        }
      });
      return null;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  Future<String> updateUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    try {
      final data = {
        'email': email,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      };
      await _store.collection('users').doc(email).update(data);
      return 'success';
    } catch (e) {
      return 'Failed to update user';
    }
  }

  getSheets(DocumentReference<Map<String, dynamic>> companyDataPath) async {
    if (sheets == null) {
      sheets = [];
      try {
        companyDataPath.collection('sheets').get().then((value) {
          if (value.docs.isNotEmpty) {
            for (var doc in value.docs) {
              sheets!.add(NameLink(
                name: doc.data()['name'],
                url: doc.data()['url'],
              ));
            }
          }
        });
      } catch (e) {
        log(e.toString());
        rethrow;
      }
    }
  }

  getTables(DocumentReference<Map<String, dynamic>> companyDataPath) async {
    if (dataTables == null) {
      dataTables = [];
      try {
        companyDataPath.collection('tables').get().then((value) {
          if (value.docs.isNotEmpty) {
            for (var doc in value.docs) {
              dataTables!.add(NameLink(
                name: doc.data()['name'],
                url: doc.data()['url'],
              ));
            }
          }
        });
      } catch (e) {
        log(e.toString());
        rethrow;
      }
    }
  }

  Future<String> getReportUrl(String name, String month) async {
    try {
      _store.collection('reports').doc('$name-$month').get().then((value) {
        if (value.exists) {
          return value.data()!['url'];
        }
      });
      return '';
    } catch (e) {
      log(e.toString());
      return '';
    }
  }

  Future<String> uploadProcess(Process process) async {
    try {
      final doc = await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('processes')
          .add(process.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> uploadProject(Project project) async {
    try {
      log('uploading project ${project.name}');
      final doc = await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('projects')
          .add(project.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return "failed";
    }
  }

  Future<String> uploadTask(Task task) async {
    try {
      final doc = await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('tasks')
          .add(task.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> uploadComments(String taskId, Comment comment) async {
    try {
      _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('comments')
          .add(comment.toMap());
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to upload comment';
    }
  }

  Future<List<Comment>> getTaskComments(Task task) async {
    try {
      List<Comment> comments = [];
      final commentsCollection = await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('comments')
          .where('taskId', isEqualTo: task.id)
          .get();
      if (commentsCollection.docs.isNotEmpty) {
        for (var doc in commentsCollection.docs) {
          final comment = Comment.fromMap(doc.data(), this);
          comments.add(comment);
        }
      }
      return comments;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }

  Future<String> initializeSchedulerData() async {
    try {
      _store
          .collection('users')
          .where('company', isEqualTo: _authController!.user!.company!)
          .snapshots()
          .listen((event) {
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            members[doc.id] = Member.fromMap(doc.data(), doc.id);
          }
          notifyListeners();
          if (!initialTasksLoaded) {
            initialTasksLoaded = true;
            // ? Fetch company data with all the tasks
            _store
                .collection(_authController!.user!.company!)
                .doc('data')
                .get()
                .then((value) {
              if (value.exists) {
                final data = value.data()!;
                departments = List.from(data['departments']);
              }
            });
            retrieveCompanyTasks();
          }
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve members';
    }
  }

  String retrieveCompanyTasks() {
    try {
      final tasksStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('tasks')
          .snapshots();
      tasksStream.listen((event) {
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            addTask(doc.id, Task.fromMap(doc.data(), this, doc.id));
          }
          notifyListeners();
        }
        if (!initialProjectsLoaded) {
          initialProjectsLoaded = true;
          retrieveCompanyProjects();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve tasks';
    }
  }

  String retrieveCompanyProjects() {
    try {
      final projectsStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('projects')
          .snapshots();
      projectsStream.listen((event) {
        projects.clear();
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            addProject(doc.id, Project.fromMap(doc.data(), this, doc.id));
          }
          notifyListeners();
        }
        if (!initialProcessesLoaded) {
          initialProcessesLoaded = true;
          retrieveCompanyProcesses();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve projects';
    }
  }

  String retrieveCompanyProcesses() {
    try {
      final processesStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('processes')
          .snapshots();
      processesStream.listen(
        (event) {
          if (event.docs.isNotEmpty) {
            for (var doc in event.docs) {
              addProcess(doc.id, Process.fromMap(doc.data(), doc.id));
            }
            notifyListeners();
          }
        },
      );
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve processes';
    }
  }

  Member? getMember(String id) {
    return members[id];
  }

  void addProcess(String id, Process process) {
    // // ? Find all the projects that belong to this process
    // for (var i = 0; i < projects.values.length; i++) {
    //   for (var j = 0; j < process.stages.length; j++) {
    //     if (projects.values.elementAt(i).currentStage ==
    //             process.stages[j].name &&
    //         projects.values.elementAt(i).processId == process.id) {
    //       process.stages[j].projects.add(projects.values.elementAt(i));
    //       break;
    //     }
    //   }
    // }

    processes[id] = process;
    notifyListeners();
  }

  void addProject(String id, Project project) {
    // // ? Find all the tasks that belong to this project
    // for (var i = 0; i < tasks.values.length; i++) {
    //   if (tasks.values.elementAt(i).projectId == project.id) {
    //     project.tasks.add(tasks.values.elementAt(i));
    //   }
    // }

    // // ? Check if this belongs to a process
    // if (project.processId != null && processes[project.processId!] != null) {
    //   for (var i = 0; i < processes[project.processId]!.stages.length; i++) {
    //     if (processes[project.processId]!.stages[i].name ==
    //         project.currentStage) {
    //       processes[project.processId]!.stages[i].projects.add(project);
    //       break;
    //     }
    //   }
    //   return;
    // }

    projects[id] = project;
    notifyListeners();
  }

  void addTask(String id, Task task) {
    // // ? Check if this belongs to a project
    // if (task.projectId != null && projects[task.projectId!] != null) {
    //   // ? Remove the task from the project if it already exists
    //   projects[task.projectId!]!.tasks.removeWhere((element) {
    //     return element.id == task.id;
    //   });
    //   projects[task.projectId!]!.tasks.add(task);
    // }

    tasks[id] = task;
    notifyListeners();
  }

  Future<String> updateTask(Task task) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('tasks')
          .doc(task.id)
          .update(task.toMap());
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update task';
    }
  }

  Future<String> updateProject(Project project) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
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

  Future<String> updateProcess(Process process) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('processes')
          .doc(process.id)
          .update(process.toMap());
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update process';
    }
  }

  Future<String> deleteTask(Task task) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('tasks')
          .doc(task.id)
          .delete();
      tasks.remove(task.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete task';
    }
  }

  Future<String> deleteProject(Project project) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('projects')
          .doc(project.id)
          .delete();
      projects.remove(project.id);
      // ? Remove all tasks that belong to this project
      for (var task in tasks.values) {
        if (task.projectId == project.id) {
          deleteTask(task);
        }
      }
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete project';
    }
  }

  Future<String> deleteProcess(Process process) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('processes')
          .doc(process.id)
          .delete();
      processes.remove(process.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete process';
    }
  }

  Future<String> uploadClient(Client client) async {
    try {
      final doc = await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('clients')
          .add(client.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> updateClient(Client client) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('clients')
          .doc(client.id)
          .update(client.toMap());
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update client';
    }
  }

  Future<String> deleteClient(Client client) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('clients')
          .doc(client.id)
          .delete();
      clients.remove(client.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete client';
    }
  }
}
