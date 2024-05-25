import 'package:flutter/foundation.dart';
import 'package:third_eye/src/models/daily_account.dart';
import 'package:third_eye/src/models/name_link.dart';
import 'package:third_eye/src/models/up_user.dart';
import 'package:third_eye/src/controllers/data/database_service.dart';

class DataController with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();

  List<AccountRecord> accounts = [];

  List<NameLink>? sheets;
  List<NameLink>? dataTables;

  DataController() {
    getSheets();
    getTables();
  }

  Future<void> createUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    await _dbService.createUser(
      email: email,
      fullName: fullName,
      phoneNumber: phoneNumber,
      profilePictureUrl: profilePictureUrl,
    );
  }

  Future<UpUser?> getUser(String email) async {
    final user = await _dbService.getUser(email);
    if (user != null) {
      return UpUser.fromMap(user);
    }
    return null;
  }

  Future<void> updateUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    await _dbService.updateUser(
      email: email,
      fullName: fullName,
      phoneNumber: phoneNumber,
      profilePictureUrl: profilePictureUrl,
    );
  }

  getSheets() async {
    if (sheets == null) {
      sheets = [];
      var sheetsList = await _dbService.getSheets();
      for (var sheet in sheetsList) {
        sheets!.add(
          NameLink(
            name: sheet['name'],
            url: sheet['url'],
          ),
        );
      }
    }
  }

  getTables() async {
    if (dataTables == null) {
      dataTables = [];
      var tablesList = await _dbService.getTables();
      for (var table in tablesList) {
        dataTables!.add(
          NameLink(
            name: table['name'],
            url: table['url'],
          ),
        );
      }
    }
  }

  Future<String> getReportUrl(String name, String month) async {
    try {
      var report = await _dbService.getReport(
        name: name,
        month: month,
      );
      return report!['url'];
    } catch (e) {
      return '';
    }
  }
}
