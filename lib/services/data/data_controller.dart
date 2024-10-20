import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart' as fb_storage;
import 'package:flow/models/check_in.dart';
import 'package:flow/models/leave_request.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/services/processes_controller.dart';
import 'package:flow/services/projects_controller.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/daily_account.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/models/up_user.dart';
import 'package:shared_preferences/shared_preferences.dart';

final dataController = DataController();

class DataController with ChangeNotifier {
  final FirebaseFirestore _store = FirebaseFirestore.instance;

  List<AccountRecord> accounts = [];

  AuthController? _authController;

  Map<String, Employee> employees = {};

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
    await tasksController.retrieveCompanyTasks();
    await projectsController.retrieveCompanyProjects();
    await projectsController.retrieveCompanyMilestones();
    await processesController.retrieveCompanyLeads();
    await processesController.retrieveCompanyProcesses();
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
      {required String id, required Employee employeeData}) async {
    try {
      final data = employeeData.toMap();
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

  Future<String> uploadComment(Comment comment) async {
    try {
      companyDoc!.collection('comments').add(comment.toMap());
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to upload comment';
    }
  }

  Future<String> initializeCompanyData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      // prefs.clear();
      DateTime? lastChecked = prefs.getString('lastChecked') == null
          ? null
          : DateTime.parse(prefs.getString('lastChecked')!);
      List<String>? employeeStrings = prefs.getStringList('employees');
      if (lastChecked == null || employeeStrings == null) {
        _store
            .collection('users')
            .where('company', isEqualTo: _authController!.user!.company!)
            .snapshots()
            .listen((event) async {
          if (event.docs.isNotEmpty) {
            for (var doc in event.docs) {
              Employee member = Employee.fromMap(doc.data(), doc.id);
              employees[doc.id] = member;
            }
            List<String> memberStrings = [];
            for (var member in employees.values) {
              memberStrings.add(member.toJson());
            }
            prefs.setStringList('members', memberStrings);
            notifyListeners();
          }
          prefs.setString('lastChecked', DateTime.now().toString());
        });
      } else {
        for (var element in employeeStrings) {
          Employee employee = Employee.fromJson(element);
          employees[employee.id] = employee;
        }
        _store
            .collection('users')
            .where('company', isEqualTo: _authController!.user!.company!)
            .where('updated', isGreaterThan: lastChecked)
            .snapshots()
            .listen((event) async {
          if (event.docs.isNotEmpty) {
            for (var doc in event.docs) {
              Employee employee = Employee.fromMap(doc.data(), doc.id);
              employees[doc.id] = employee;
            }
            List<String> employeeStrings = [];
            for (var employee in employees.values) {
              employeeStrings.add(employee.toJson());
            }
            prefs.setStringList('employees', employeeStrings);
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
      return 'Failed to retrieve employees';
    }
  }

  Employee? getEmployee(String id) {
    return employees[id];
  }

  List<Employee> getEmployees(List<dynamic> ids) {
    List<Employee> employees = [];
    for (var id in ids) {
      if (this.employees[id] != null) {
        employees.add(this.employees[id]!);
      }
    }
    return employees;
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
      final newsCollectionReference = await companyDoc!.collection('notices');
      late final QuerySnapshot<Map<String, dynamic>> newsCollection;
      if (_authController!.user!.role == 'admin') {
        newsCollection = await newsCollectionReference.get();
      } else {
        newsCollection = await newsCollectionReference
            .where('departments',
                arrayContains: authController.user!.department) 
            .get();
      }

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
      final data = notice.toMap();
      data.remove('id');
      data['updated'] = DateTime.now();
      await companyDoc!
          .collection('notices')
          .doc(notice.id)
          .update(data);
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

  Future<String> updateEmployee(Employee employee) async {
    try {
      final data = employee.toMap();
      data['updated'] = DateTime.now();
      await _store.collection('users').doc(employee.id).update(data);
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update member';
    }
  }
}
