import 'dart:developer';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/lead.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flow/models/process.dart';

final processesController = ProcessesController();

class ProcessesController with ChangeNotifier {
  Map<String, Lead> leads = {};
  Map<String, Process> processes = {};
  Future<String> uploadProcess(Process process) async {
    try {
      final doc = await dataController.companyDoc!
          .collection('processes')
          .add(process.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> retrieveCompanyProcesses() async {
    try {
      final processesStream =
          dataController.companyDoc!.collection('processes').snapshots();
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

  List<Lead> getClientsOfStageByName(String stageName) {
    return leads.values.where((e) => e.currentStage == stageName).toList();
  }

  Future<String> updateProcess(
      {required Process process,
      required List<Map<String, dynamic>> tracker}) async {
    try {
      await dataController.companyDoc!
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

  Future<String> deleteProcess(Process process) async {
    try {
      await dataController.companyDoc!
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

  Future<String> retrieveCompanyLeads() async {
    try {
      final leadsStream =
          dataController.companyDoc!.collection('leads').snapshots();
      leadsStream.listen((event) async {
        if (event.docs.isNotEmpty) {
          for (var doc in event.docs) {
            leads[doc.id] = Lead.fromMap(doc.data(), dataController, doc.id);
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

  Future<String> deleteClient(Lead lead) async {
    try {
      await dataController.companyDoc!
          .collection('leads')
          .doc(lead.id)
          .delete();
      leads.remove(lead.id);
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to delete lead';
    }
  }

  Future<String> uploadLead(Lead lead) async {
    try {
      final doc = await dataController.companyDoc!
          .collection('leads')
          .add(lead.toMap());
      notifyListeners();
      return doc.id;
    } catch (e) {
      log(e.toString());
      return 'failed';
    }
  }

  Future<String> updateLead(Lead lead) async {
    try {
      await dataController.companyDoc!
          .collection('leads')
          .doc(lead.id)
          .update(lead.toMap());
      notifyListeners();
      return 'success';
    } catch (e) {
      log(e.toString());
      return 'Failed to update lead';
    }
  }

  Future<String> uploadFileToLead(
      {required Lead lead,
      required Uint8List file,
      required String name}) async {
    try {
      final ref =
          FirebaseStorage.instance.ref().child('leads/${lead.id}/$name');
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

  Future<String> deleteFile({required Lead lead, required String name}) async {
    try {
      lead.files.remove(name);
      await updateLead(lead);
      final ref =
          FirebaseStorage.instance.ref().child('leads/${lead.id}/$name');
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
      final commentsCollection = await dataController.companyDoc!
          .collection('comments')
          .where('leadId', isEqualTo: lead.id)
          .get();
      if (commentsCollection.docs.isNotEmpty) {
        for (var doc in commentsCollection.docs) {
          final comment = Comment.fromMap(doc.data(), dataController);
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
