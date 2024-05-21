import 'package:flutter/foundation.dart';
import 'package:third_eye/src/models/daily_account.dart';
import 'package:third_eye/src/models/name_link.dart';
import 'package:third_eye/src/models/up_user.dart';
import 'package:third_eye/src/controllers/data/database_service.dart';

class DataController with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();

  List<AccountRecord> accounts = [];

  List<NameLink>? sheets;
  bool dbInitialized = false;

  initDatabase() async {
    await _dbService.initDatabase();
    dbInitialized = true;
    notifyListeners();
    getSheets();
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
      id: id,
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
      id: id,
      profilePictureUrl: profilePictureUrl,
    );
  }

  Future<void> deleteUser(String email) async {
    await _dbService.deleteUser(email);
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
