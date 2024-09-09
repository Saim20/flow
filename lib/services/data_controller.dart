import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart' as fb_storage;
import 'package:flutter/foundation.dart';
import 'package:flow/services/auth_controller.dart';
import 'package:flow/models/client.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/daily_account.dart';
import 'package:flow/models/member.dart';
import 'package:flow/models/name_link.dart';
import 'package:flow/models/process.dart';
import 'package:flow/models/project.dart';
import 'package:flow/models/task.dart';
import 'package:flow/models/up_user.dart';
import 'package:shared_preferences/shared_preferences.dart';

final dataController = DataController();

class DataController with ChangeNotifier {
  final FirebaseFirestore _store = FirebaseFirestore.instance;

  List<AccountRecord> accounts = [];

  AuthController? _authController;

  Map<String, Member> members = {};
  Map<String, Task> projectTasks = {};
  Map<String, Task> processTasks = {};
  Map<String, Task> departmentTasks = {};
  Map<String, Project> projects = {};
  Map<String, Client> clients = {};
  Map<String, Process> processes = {};

  List<String> departments = [];
  List<String> designations = [];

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
    initializeCompanyData();
    retrieveCompanyTasks();
    retrieveCompanyProjects();
    retrieveCompanyClients();
    retrieveCompanyProcesses();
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
        'updated': DateTime.now(),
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

  Future<String> editUser(
      {required String id, required Member memberData}) async {
    try {
      final data = memberData.toMap();
      data.remove('id');
      data['updated'] = DateTime.now();
      await _store.collection('users').doc(id).update(data);
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update user';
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
      log('getting report url for $name-$month');
      _store
          .collection(authController.user!.company!)
          .doc('data')
          .collection('reports')
          .doc('$name-$month')
          .get()
          .then((value) {
        if (value.exists) {
          return value.data()!['url'];
        }
      });
      return 'Not Found';
    } catch (e) {
      log(e.toString());
      return 'Unknown error';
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

  Future<String> uploadComment(Comment comment) async {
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

  Future<String> uploadFileToClient(
      {required Client client,
      required Uint8List file,
      required String name}) async {
    try {
      final ref = fb_storage.FirebaseStorage.instance
          .ref()
          .child('clients/${client.id}/$name');
      await ref.putData(file);
      final url = await ref.getDownloadURL();
      client.files[name] = url;
      await updateClient(client);
      return 'success';
    } on FirebaseException catch (e) {
      log(e.toString());
      return 'Failed to upload file';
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

  Future<String> initializeCompanyData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      // prefs.clear();
      final DateTime? lastChecked = prefs.getString('lastChecked') == null
          ? null
          : DateTime.parse(prefs.getString('lastChecked')!);
      if (lastChecked == null) {
        log('lastChecked is null');
        _store
            .collection('users')
            .where('company', isEqualTo: _authController!.user!.company!)
            .snapshots()
            .listen((event) async {
          if (event.docs.isNotEmpty) {
            List<String> memberStrings = [];
            for (var doc in event.docs) {
              Member member = Member.fromMap(doc.data(), doc.id);
              members[doc.id] = member;
              memberStrings.add(member.toJson());
            }
            prefs.setStringList('members', memberStrings);
            prefs.setString('lastChecked', DateTime.now().toString());
            notifyListeners();
          }
        });
      } else {
        log('lastChecked: $lastChecked');
        List<String> memberStrings = prefs.getStringList('members')!;
        for (var element in memberStrings) {
          Member member = Member.fromJson(element);
          members[member.id] = member;
        }
        _store
            .collection('users')
            .where('company', isEqualTo: _authController!.user!.company!)
            .where('updated', isGreaterThan: lastChecked)
            .snapshots()
            .listen((event) async {
          if (event.docs.isNotEmpty) {
            for (var doc in event.docs) {
              Member member = Member.fromMap(doc.data(), doc.id);
              members[doc.id] = member;
            }
            List<String> memberStrings = [];
            for (var member in members.values) {
              memberStrings.add(member.toJson());
            }
            prefs.setStringList('members', memberStrings);
            notifyListeners();
          }
        });
      }

      // ? Fetch company data
      _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .get()
          .then((value) {
        if (value.exists) {
          final data = value.data()!;
          departments = List.from(data['departments']);
          designations = List.from(data['designations']);
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve members';
    }
  }

  Future<String> retrieveCompanyTasks() async {
    try {
      final tasksStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('tasks')
          .snapshots();
      tasksStream.listen((event) async {
        if (event.docs.isNotEmpty) {
          departmentTasks.clear();
          projectTasks.clear();
          processTasks.clear();
          for (var doc in event.docs) {
            Task task = Task.fromMap(doc.data(), this, doc.id);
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
          notifyListeners();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve tasks';
    }
  }

  Future<String> retrieveCompanyProjects() async {
    try {
      final projectsStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('projects')
          .snapshots();
      projectsStream.listen((event) async {
        projects.clear();
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            projects[doc.id] = Project.fromMap(doc.data(), this, doc.id);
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

  Future<String> retrieveCompanyClients() async {
    try {
      final clientsStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('clients')
          .snapshots();
      clientsStream.listen((event) async {
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            clients[doc.id] = Client.fromMap(doc.data(), this, doc.id);
          }
          notifyListeners();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve clients';
    }
  }

  Future<String> retrieveCompanyProcesses() async {
    try {
      final processesStream = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('processes')
          .snapshots();
      processesStream.listen(
        (event) async {
          if (event.docs.isNotEmpty) {
            for (var doc in event.docs) {
              processes[doc.id] = Process.fromMap(doc.data(), doc.id);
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

  List<Member> getMembers(List<dynamic> ids) {
    List<Member> members = [];
    for (var id in ids) {
      if (this.members[id] != null) {
        members.add(this.members[id]!);
      }
    }
    return members;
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
      for (var task in projectTasks.values) {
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

  Future<String> bindCompany(String company, String code) async {
    try {
      bool codeCorrect = false;
      final doc = await _store.collection(company).doc('data').get();
      if (doc.exists) {
        if (doc.data()!['code'] == code) {
          codeCorrect = true;
        } else {
          return 'Invalid code';
        }
      } else {
        throw Exception('Company not found');
      }
      if (codeCorrect) {
        await _store
            .collection('users')
            .doc(_authController!.user!.uid)
            .update({
          'company': company,
        });
        return 'success';
      }
    } catch (e) {
      log(e.toString());
      return 'Company not found';
    }
  }

  Future<String> deleteFile(
      {required Client client, required String name}) async {
    try {
      client.files.remove(name);
      await updateClient(client);
      final ref = fb_storage.FirebaseStorage.instance
          .ref()
          .child('clients/${client.id}/$name');
      await ref.delete();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete file';
    }
  }

  Future<List<Comment>> getClientComments(Client client) async {
    try {
      List<Comment> comments = [];
      final commentsCollection = await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('comments')
          .where('clientId', isEqualTo: client.id)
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

  Future<String> updateProfile(
      {required String name,
      required String email,
      required String address,
      required String phone,
      required String department,
      required String designation}) async {
    try {
      await _store.collection('users').doc(_authController!.user!.uid).update({
        'full_name': name,
        'email': email,
        'address': address,
        'phone_number': phone,
        'department': department,
        'designation': designation,
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update profile';
    }
  }

  List<Task> getAllTasksOfUser() {
    List<Task> tasks = [];
    for (var task in departmentTasks.values) {
      for (var member in task.assignees) {
        if (member.id == _authController!.user!.uid) {
          tasks.add(task);
        }
      }
    }
    for (var task in projectTasks.values) {
      for (var member in task.assignees) {
        if (member.id == _authController!.user!.uid) {
          tasks.add(task);
        }
      }
    }
    for (var task in processTasks.values) {
      for (var member in task.assignees) {
        if (member.id == _authController!.user!.uid) {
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
}
