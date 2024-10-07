import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart' as fb_storage;
import 'package:flow/models/check_in.dart';
import 'package:flow/models/leave_request.dart';
import 'package:flow/models/notice.dart';
import 'package:flutter/foundation.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/models/lead.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/daily_account.dart';
import 'package:flow/models/member.dart';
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
  Map<String, Lead> leads = {};
  Map<String, Process> processes = {};

  Map<String, GeoPoint> sites = {};

  List<String> departments = [];
  List<String> designations = [];

  DocumentReference<Map<String, dynamic>>? companyDoc;

  setAuthController(AuthController authController) {
    _authController = authController;
  }

  companyPostLogin() async {
    companyDoc =
        _store.collection('companies').doc(_authController!.user!.company!);
    // (await SharedPreferences.getInstance()).clear();
    await initializeCompanyData().then((value) {
      if (value == 'success') {
        log('Company data initialized');
      } else {
        log('Failed to initialize company data');
      }
    });
    await retrieveCompanyTasks();
    await retrieveCompanyProjects();
    await retrieveCompanyLeads();
    await retrieveCompanyProcesses();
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

  Future<String> getReportUrl(
    String name,
    String month,
  ) async {
    try {
      log('getting report url for $name-$month');
      companyDoc!.collection('reports').doc('$name-$month').get().then((value) {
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
      final doc =
          await companyDoc!.collection('processes').add(process.toMap());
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
      final doc = await companyDoc!.collection('projects').add(project.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return "failed";
    }
  }

  Future<String> uploadTask(Task task) async {
    try {
      final data = task.toMap();
      data['updated'] = DateTime.now();
      final doc = await companyDoc!.collection('tasks').add(data);
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> uploadComment(Comment comment) async {
    try {
      companyDoc!.collection('comments').add(comment.toMap());
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to upload comment';
    }
  }

  Future<String> uploadFileToLead(
      {required Lead lead,
      required Uint8List file,
      required String name}) async {
    try {
      final ref = fb_storage.FirebaseStorage.instance
          .ref()
          .child('leads/${lead.id}/$name');
      await ref.putData(file);
      final url = await ref.getDownloadURL();
      lead.files[name] = url;
      await updateLead(lead);
      return 'success';
    } on FirebaseException catch (e) {
      log(e.toString());
      return 'Failed to upload file';
    }
  }

  Future<List<Comment>> getTaskComments(Task task) async {
    try {
      List<Comment> comments = [];
      final commentsCollection = await companyDoc!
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
      DateTime? lastChecked = prefs.getString('lastChecked') == null
          ? null
          : DateTime.parse(prefs.getString('lastChecked')!);
      List<String>? memberStrings = prefs.getStringList('members');
      if (lastChecked == null || memberStrings == null) {
        _store
            .collection('users')
            .where('company', isEqualTo: _authController!.user!.company!)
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
          prefs.setString('lastChecked', DateTime.now().toString());
        });
      } else {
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
          prefs.setString('lastChecked', DateTime.now().toString());
        });
      }

      // ? Fetch company data
      companyDoc!.get().then((value) {
        if (value.exists) {
          final data = value.data()!;
          departments = List.from(data['departments']);
          designations = List.from(data['designations']);
          final sites = data['sites'];
          for (var site in sites.keys) {
            this.sites[site] = sites[site];
          }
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
      SharedPreferences prefs = await SharedPreferences.getInstance();
      // prefs.clear();
      final DateTime? lastChecked = prefs.getString('lastChecked') == null
          ? null
          : DateTime.parse(prefs.getString('lastChecked')!);

      if (lastChecked == null) {
        final tasksStream = companyDoc!.collection('tasks').snapshots();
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
            List<String> taskStrings = [];
            for (var task in departmentTasks.values) {
              taskStrings.add(task.toJson());
            }
            for (var task in projectTasks.values) {
              taskStrings.add(task.toJson());
            }
            for (var task in processTasks.values) {
              taskStrings.add(task.toJson());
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
        final tasksStream = companyDoc!
            .collection('tasks')
            .where('updated', isGreaterThan: lastChecked)
            .snapshots();
        tasksStream.listen((event) async {
          if (event.docs.isNotEmpty) {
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
            List<String> taskStrings = [];
            for (var task in departmentTasks.values) {
              taskStrings.add(task.toJson());
            }
            for (var task in projectTasks.values) {
              taskStrings.add(task.toJson());
            }
            for (var task in processTasks.values) {
              taskStrings.add(task.toJson());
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

  Future<String> retrieveCompanyProjects() async {
    try {
      final projectsStream = companyDoc!.collection('projects').snapshots();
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

  Future<String> retrieveCompanyLeads() async {
    try {
      final leadsStream = companyDoc!.collection('leads').snapshots();
      leadsStream.listen((event) async {
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            leads[doc.id] = Lead.fromMap(doc.data(), this, doc.id);
          }
          notifyListeners();
        }
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve leads';
    }
  }

  Future<String> retrieveCompanyProcesses() async {
    try {
      final processesStream = companyDoc!.collection('processes').snapshots();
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
      final data = task.toMap();
      data['updated'] = DateTime.now();
      await companyDoc!.collection('tasks').doc(task.id).update(data);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update task';
    }
  }

  Future<String> updateProject(Project project) async {
    try {
      await companyDoc!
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

  Future<String> updateProcess(
      {required Process process,
      required List<Map<String, dynamic>> tracker}) async {
    try {
      await companyDoc!
          .collection('processes')
          .doc(process.id)
          .update(process.toMap());
      // * Update all lead stages
      for (var stage in tracker) {
        if (stage['changed']) {
          List<Lead> leadsToChange = getClientsOfStageByName(stage['name']);
          for (var lead in leadsToChange) {
            lead.currentStage = stage['newName'];
            await updateLead(lead);
          }
        }
      }
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update process';
    }
  }

  List<Lead> getClientsOfStageByName(String stageName) {
    return leads.values.where((e) => e.currentStage == stageName).toList();
  }

  Future<String> deleteTask(Task task) async {
    try {
      await companyDoc!.collection('tasks').doc(task.id).delete();
      if (task.department != null) {
        departmentTasks.remove(task.id);
      }
      if (task.projectId != null) {
        projectTasks.remove(task.id);
      }
      if (task.processId != null) {
        processTasks.remove(task.id);
      }
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete task';
    }
  }

  Future<String> deleteProject(Project project) async {
    try {
      await companyDoc!.collection('projects').doc(project.id).delete();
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
      await companyDoc!.collection('processes').doc(process.id).delete();
      processes.remove(process.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete process';
    }
  }

  Future<String> uploadLead(Lead lead) async {
    try {
      final doc = await companyDoc!.collection('leads').add(lead.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> updateLead(Lead lead) async {
    try {
      await companyDoc!.collection('leads').doc(lead.id).update(lead.toMap());
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update lead';
    }
  }

  Future<String> deleteClient(Lead lead) async {
    try {
      await companyDoc!.collection('leads').doc(lead.id).delete();
      leads.remove(lead.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete lead';
    }
  }

  Future<String> bindCompany(String company, String code) async {
    try {
      bool codeCorrect = false;
      final doc = await _store.collection('companies').doc(company).get();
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

  Future<String> deleteFile({required Lead lead, required String name}) async {
    try {
      lead.files.remove(name);
      await updateLead(lead);
      final ref = fb_storage.FirebaseStorage.instance
          .ref()
          .child('leads/${lead.id}/$name');
      await ref.delete();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete file';
    }
  }

  Future<List<Comment>> getClientComments(Lead lead) async {
    try {
      List<Comment> comments = [];
      final commentsCollection = await companyDoc!
          .collection('comments')
          .where('leadId', isEqualTo: lead.id)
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

  Future<String> addNotice(Notice notice, List<Uint8List> attachments,
      List<String> fileNames) async {
    try {
      String id =
          Timestamp.fromDate(DateTime.now()).millisecondsSinceEpoch.toString() +
              _authController!.user!.uid.substring(0, 4);
      for (var i = 0; i < attachments.length; i++) {
        final ref = fb_storage.FirebaseStorage.instance
            .ref()
            .child('notice/$id/${fileNames[i]}');
        await ref.putData(attachments[i]);
        final url = await ref.getDownloadURL();
        notice.attachmentLinks.add(url);
        notice.attachmentNames.add(fileNames[i]);
      }
      final finalNotice = notice.toMap();
      finalNotice.remove('id');
      await companyDoc!.collection('notices').doc(id).set(finalNotice);
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to add notice';
    }
  }

  Future<String> deleteNotice(Notice notice) async {
    try {
      // Delete attachments
      for (var i = 0; i < notice.attachmentLinks.length; i++) {
        final ref = fb_storage.FirebaseStorage.instance
            .ref()
            .child('notice/${notice.id}/${notice.attachmentNames[i]}');
        await ref.delete();
      }
      await companyDoc!.collection('notices').doc(notice.id).delete();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete notice';
    }
  }

  Future<List<Notice>> getNotices() async {
    try {
      List<Notice> news = [];
      final newsCollection = await companyDoc!.collection('notices').get();
      if (newsCollection.docs.isNotEmpty) {
        for (var doc in newsCollection.docs) {
          news.add(Notice.fromMap(doc.data(), doc.id));
        }
      }
      return news;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }

  Future<String> updateNotice(Notice notice) async {
    try {
      await companyDoc!
          .collection('notices')
          .doc(notice.id)
          .update(notice.toMap());
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update notice';
    }
  }

  Future<String> addLeaveRequest(
      LeaveRequest leaveRequest, Uint8List? attachment) async {
    try {
      String id =
          Timestamp.fromDate(DateTime.now()).millisecondsSinceEpoch.toString() +
              _authController!.user!.uid.substring(0, 4);
      // Upload attachment
      if (attachment != null) {
        final ref = fb_storage.FirebaseStorage.instance
            .ref()
            .child('leave_requests/$id/${leaveRequest.attachmentName}');
        await ref.putData(attachment);
        final url = await ref.getDownloadURL();
        leaveRequest.attachmentUrl = url;
      }
      await companyDoc!
          .collection('leave_requests')
          .doc(id)
          .set(leaveRequest.toMap());
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to add leave request';
    }
  }

  Future<String> deleteLeaveRequest(LeaveRequest leaveRequest) async {
    try {
      // Delete attachment
      if (leaveRequest.attachmentUrl != null) {
        final ref = fb_storage.FirebaseStorage.instance.ref().child(
            'leave_requests/${leaveRequest.id}/${leaveRequest.attachmentName}');
        await ref.delete();
      }
      await companyDoc!
          .collection('leave_requests')
          .doc(leaveRequest.id)
          .delete();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete leave request';
    }
  }

  Future<List<LeaveRequest>> getLeaveRequests() async {
    try {
      List<LeaveRequest> leaveRequests = [];
      final leaveRequestsCollection =
          await companyDoc!.collection('leave_requests').get();
      if (leaveRequestsCollection.docs.isNotEmpty) {
        for (var doc in leaveRequestsCollection.docs) {
          leaveRequests.add(LeaveRequest.fromMap(doc.data(), doc.id));
        }
      }
      return leaveRequests;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }

  Future<String> approveLeaveRequest(LeaveRequest leaveRequest) async {
    try {
      await companyDoc!
          .collection('leave_requests')
          .doc(leaveRequest.id)
          .update({
        'status': 'Approved',
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to approve leave request';
    }
  }

  Future<String> rejectLeaveRequest(LeaveRequest leaveRequest) async {
    try {
      await companyDoc!
          .collection('leave_requests')
          .doc(leaveRequest.id)
          .update({
        'status': 'Rejected',
      });
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to reject leave request';
    }
  }

  Future<List<CheckIn>> getTodaysCheckIns() {
    final today = DateTime.now();
    final calculatedToday = DateTime(today.year, today.month, today.day);
    final result = companyDoc!
        .collection('daily_accounts')
        .where('uid', isEqualTo: authController.user!.uid)
        .where('date', isEqualTo: calculatedToday)
        .orderBy('checkInTime', descending: true)
        .get();
    return result.then((value) {
      List<CheckIn> checkIns = [];
      for (var doc in value.docs) {
        checkIns.add(CheckIn.fromMap(doc.data()));
      }
      return checkIns;
    });
  }

  Future<String> checkIn({
    required CheckIn checkIn,
  }) {
    return companyDoc!
        .collection('daily_accounts')
        .add(checkIn.toMap())
        .then((value) {
      return 'success';
    }).catchError((e) {
      return 'Failed to check in';
    });
  }

  Future<String> updateMember(Member member) async {
    try {
      final data = member.toMap();
      data['updated'] = DateTime.now();
      await _store.collection('users').doc(member.id).update(data);
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update member';
    }
  }
}
