import 'dart:developer';

import 'package:mongo_dart/mongo_dart.dart';

class DatabaseService {
  late Db _db;
  static const _uriString =
      "mongodb+srv://dbUser:vpSfYjrbhBiTHZME@cluster0.x45ogqj.mongodb.net/upturn?retryWrites=true&w=majority&appName=Cluster0";

  Future<void> initDatabase() async {
    try {
      _db = await Db.create(_uriString);
      await _db.open();
      log('Database initialized');
    } on Exception catch (e) {
      log(e.toString());
    }
  }

  Future<void> createUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    try {
      _db.collection('users').insert({
        '_id': id,
        'email': email,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUser(String email) async {
    try {
      var user = _db.collection('users').findOne(where.eq('email', email));
      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    try {
      _db.collection('users').update(
        where.eq('email', email),
        {
          '_id': id,
          'email': email,
          'full_name': fullName,
          'phone_number': phoneNumber,
          'profile_picture_url': profilePictureUrl,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteUser(String email) async {
    try {
      _db.collection('users').remove(where.eq('email', email));
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getSheets() async {
    try {
      var result = _db.collection('sheets').find();
      return await result.toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getReport({
    required String name,
    required String month,
  }) async {
    try {
      var result = await _db
          .collection('reports')
          .findOne(where.eq('name', name).eq('month', month));
      return result;
    } catch (e) {
      rethrow;
    }
  }
}
