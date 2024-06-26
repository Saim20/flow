import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/models/comment.dart';
import 'package:third_eye/src/models/daily_account.dart';
import 'package:third_eye/src/models/member.dart';
import 'package:third_eye/src/models/name_link.dart';
import 'package:third_eye/src/models/process.dart';
import 'package:third_eye/src/models/project.dart';
import 'package:third_eye/src/models/task.dart';
import 'package:third_eye/src/models/up_user.dart';

class DataController with ChangeNotifier {
  final FirebaseFirestore _store = FirebaseFirestore.instance;

  List<AccountRecord> accounts = [];

  AuthController? _authController;

  Map<String,Member?> members = {};
  Map<String,Project?> projects = {};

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
  }

  void userPostLogin() {}

  Future<String> createUser({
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
      await _store.collection('users').doc(email).set(data);
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to create user';
    }
  }

  Future<UpUser?> getUser(String email) async {
    try {
      final doc = await _store.collection('users').doc(email).get();
      if (doc.exists) {
        Map<String, dynamic> user = doc.data()!;
        return UpUser.fromMap(user);
      }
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
      final processCollection = _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('processes');

      await processCollection.add(process.toMap());
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to upload process';
    }
  }

  Future<String> uploadProject(Project project) async {
    try {
      await _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('projects')
          .add(project.toMap());
      return "success";
    } catch (e) {
      log(e.toString());
      return "Failed to upload project";
    }
  }

  Future<String> retrieveCompanyMembers()async{
    try {
      final membersCollection = await _store.collection('users').where('company', isEqualTo: _authController!.user!.company!).get();
      if (membersCollection.docs.isNotEmpty) {
        for (var doc in membersCollection.docs) {
          members[doc.id] = Member.fromMap(doc.data());
        }
      }
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to retrieve members';
    }
  }

  Member? getMember(String id) {
    return members[id];
  }

  uploadComment(Comment comment, String projectId, String taskId) {
    try {
      _store
          .collection(_authController!.user!.company!)
          .doc('data')
          .collection('comments')
          .add(comment.toMap());
    } catch (e) {
      log(e.toString());
    }
  }
}
